function generate_task_set()
%
numTaskSets = 450;     
n = 10; % number of tasks
m = 4; % number of cores

U_values = 0.1:0.1:1.0;  % system utilization
P_min = 1; % minimum level of parallelism
P_max = m; % maximum level of parallelism

Tmin = 10000;
Tmax = 100000;
gran = 5000;

maxJobs = 100000;

deadline_factor = 1:1:3;

num_nodes_min = 1;       % DAG size
num_nodes_max = 1;

folder = 'experiments_task_set';
if ~exist(folder, 'dir')
    mkdir(folder);
else
    delete(fullfile(folder, '*'));
end
%
for U_sys = U_values
    for p_max = P_min:P_max
        U_total = p_max * U_sys;
        for ts = 1:numTaskSets
            rng(ts*1000 + round(U_sys*100)*100 + p_max);
            %
            while true
                Ti = gran * round( ...
                    exp(log(Tmin) + (log(Tmax)-log(Tmin))*rand(n,1)) / gran);

                H = Ti(1);
                for i = 2:n
                    H = lcm(H, Ti(i));
                end

                if sum(H ./ Ti) <= maxJobs
                    break;
                end
            end
            %
            for d = deadline_factor
                %
                Ui = randfixedsum(n, 1, U_total, 0.001, 1);
                %
                filename = fullfile(folder, ...
                                        sprintf('E_u%d_p%d_n%d_d%d_i%d.txt', ...
                                        round(U_sys*100), p_max, n, d, ts));
                fid = fopen(filename,'w');
                if fid == -1
                    error('Cannot open %s', filename);
                end
                %
                for i = 1:n
                    %
                    T = Ti(i);
                    U = Ui(i);
                    D = d * T;
                    %
                    fprintf(fid,"T, %d, %d, %d\n", i, T, D);
                    %
                    num_nodes = randi([num_nodes_min num_nodes_max]);
                    %
                    vertex_str = '';
                    % TODO: implement generic logic to select moldable or rigid
					% for p = p_max:p_max % rigid 
					%
                    for p = 1:p_max
                        WCET = floor((U*T) / p);
                        BCET = floor(WCET/2);
                        %
                        if ~isempty(vertex_str)
                            vertex_str = [vertex_str, ';'];
                        end
                        
                        vertex_str = [vertex_str, sprintf('%d:%d:%d', p, BCET, WCET)];
                    end
                    %
    
                    %fprintf(fid,"V, %d, 0, 0, 0, {%s}\n", ...
                    %    i, vertex_str);
    
                    if 1 % <---------------
                        for v = 0:num_nodes-1
                           if v == 0
                                fprintf(fid,"V, %d, %d, 0, 0, {%s}\n", ...
                                    i, v, vertex_str);
                            else
                                fprintf(fid,"V, %d, %d, 0, 0, {%s}, %d\n", ...
                                    i, v, vertex_str, v-1);
                            end
                        end
                    end
                end
                %
                fclose(fid);
            end
        end
    end
end
end