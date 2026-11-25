function [b,fval] =  runnested(x,y,b0) 
[b,fval] = fminunc(@nestedcostfun,b0);
% Nested function that computes the objective function     
    function pay2 = nestedcostfun(beta)
        pay2 = 0;
        sig = NaN([1 size(x,1)]);
    
        for index = 1:size(x,1)
            this_x = x(index,:);
            dv = 1/(1+exp(-1*(beta*transpose(this_x)))); % can use logit here
            sig(index) = dv;
        end
    
        for row = 1:size(sig,2)
            this_y = y(row);
            this_y_hat = sig(row);
                
            % skipping invalid probabilities 
            
            if (this_y_hat==0|this_y_hat==1);
                continue;
            else;
                this_cost_2 = -(this_y*log(this_y_hat)+(1-this_y)*log(1-this_y_hat));
                pay2 = pay2 + this_cost_2;
            end
  
        end
        %disp(pay2);   
    end
end
