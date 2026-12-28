package BCD;

    function automatic [2:0][3:0] round3(
        input logic [5:0][3:0] D
    );

        if(D[2:0] >= 12'h500) return add3(D[5:3], 1);
        else return D[5:3];

    endfunction

    function automatic [3:0][3:0] add3(
        input logic [2:0][3:0] D1, 
        input logic [2:0][3:0] D2
        );

        logic [3:0][3:0] sum = 0;
        logic carry = 0;

        for(logic [1:0] i=0; i < 3; i++) begin
            {sum[i+1], sum[i]} = {4'h0 ,D1[i]} + {4'h0, D2[i]} + carry;
            if({sum[i+1], sum[i]} >= 4'hA) begin 
                sum[i] = sum[i] - 4'hA;
                carry = 1; 
            end
            else carry = 0;
        end

        return sum;
        
    endfunction

    function automatic [4:0][3:0] add4(
        input logic [3:0][3:0] D1, 
        input logic [3:0][3:0] D2
        );

        logic [4:0][3:0] sum = 0;
        logic carry = 0;

        for(logic [2:0] i=0; i < 4; i++) begin
            {sum[i+1], sum[i]} = {4'h0 ,D1[i]} + {4'h0, D2[i]} + carry;
            if({sum[i+1], sum[i]} >= 4'hA) begin 
                sum[i] = sum[i] - 4'hA;
                carry = 1; 
            end
            else carry = 0;
        end

        return sum;
        
    endfunction

    function automatic [6:0][3:0] add6(
        input logic [5:0][3:0] D1, 
        input logic [5:0][3:0] D2
        );

        logic [6:0][3:0] sum = 0;
        logic carry = 0;

        for(logic [2:0] i=0; i < 6; i++) begin
            {sum[i+1], sum[i]} = {4'h0 ,D1[i]} + {4'h0, D2[i]} + carry;
            if({sum[i+1], sum[i]} >= 4'hA) begin 
                sum[i] = sum[i] - 4'hA;
                carry = 1; 
            end
            else carry = 0;
        end

        return sum;
        
    endfunction

    function automatic [7:0][3:0] add7(
        input logic [6:0][3:0] D1, 
        input logic [6:0][3:0] D2
        );

        logic [7:0][3:0] sum = 0;
        logic carry = 0;

        for(logic [3:0] i=0; i < 7; i++) begin
            {sum[i+1], sum[i]} = {4'h0 ,D1[i]} + {4'h0, D2[i]} + carry;
            if({sum[i+1], sum[i]} >= 4'hA) begin 
                sum[i] = sum[i] - 4'hA;
                carry = 1; 
            end
            else carry = 0;
        end

        return sum;
        
    endfunction

    function automatic [2:0][3:0] sub3(
        input logic [2:0][3:0] D1, 
        input logic [2:0][3:0] D2
        );

        logic [2:0][3:0] d1, d2;
        logic [3:0][3:0] diff = 0;
        logic borrow = 0;

        if(D1 > D2) begin d1 = D1; d2 = D2; end
        else begin d1 = D2; d2 = D1; end

        for(logic [1:0] i=0; i < 3; i++) begin
            {diff[i+1], diff[i]} = {4'h0 ,d1[i]} - {4'h0, d2[i]} - borrow;
            if(diff[i+1]==4'hF) begin
                diff[i] = diff[i] + 4'hA;
                borrow = 1;
            end
            else borrow = 0;
        end

        return diff;
        
    endfunction

    function automatic [5:0][3:0] sub6(
        input logic [5:0][3:0] D1, 
        input logic [5:0][3:0] D2
        );

        logic [5:0][3:0] d1, d2;
        logic [6:0][3:0] diff = 0;
        logic borrow = 0;

        if(D1 > D2) begin d1 = D1; d2 = D2; end
        else begin d1 = D2; d2 = D1; end

        for(logic [2:0] i=0; i < 6; i++) begin
            {diff[i+1], diff[i]} = {4'h0 ,d1[i]} - {4'h0, d2[i]} - borrow;
            if(diff[i+1]==4'hF) begin
                diff[i] = diff[i] + 4'hA;
                borrow = 1;
            end
            else borrow = 0;
        end

        return diff;
        
    endfunction

    function automatic [6:0][3:0] s_sub6(
        input logic [5:0][3:0] D1, 
        input logic [5:0][3:0] D2
        );

        logic [6:0][3:0] diff = 0;
        logic borrow = 0;
        logic [5:0][3:0] abs;

        for(logic [2:0] i=0; i < 6; i++) begin
            {diff[i+1], diff[i]} = {4'h0 ,D1[i]} - {4'h0, D2[i]} - borrow;
            if(diff[i+1]==4'hF) begin
                diff[i] = diff[i] + 4'hA;
                borrow = 1;
            end
            else borrow = 0;
        end

        if(diff[6] != 0) begin
            abs = sub7(28'h1000000, {4'h0, diff[5:0]});
            diff = {4'hF, abs};
        end

        return diff;
        
    endfunction

    function automatic [6:0][3:0] sub7(
        input logic [6:0][3:0] D1, 
        input logic [6:0][3:0] D2
        );

        logic [6:0][3:0] d1, d2;
        logic [7:0][3:0] diff = 0;
        logic borrow = 0;

        if(D1 > D2) begin d1 = D1; d2 = D2; end
        else begin d1 = D2; d2 = D1; end

        for(logic [2:0] i=0; i < 7; i++) begin
            {diff[i+1], diff[i]} = {4'h0 ,d1[i]} - {4'h0, d2[i]} - borrow;
            if(diff[i+1]==4'hF) begin
                diff[i] = diff[i] + 4'hA;
                borrow = 1;
            end
            else borrow = 0;
        end

        return diff;
        
    endfunction

    function automatic [5:0][3:0] mul3(
        input logic [2:0][3:0] D1, 
        input logic [2:0][3:0] D2
        );

        logic [5:0][3:0] prod = 0;
        logic [2:0][3:0] row = 0;
        logic [4:0][3:0] column = 0;

        for(logic [1:0] k = 0; k < 3; k++) begin
            column = 0;
            for(logic [1:0] j = 0; j < 3; j++) begin
                row = 0;
                for(logic [3:0] i = 0; i < D2[k]; i++) begin
                    row = add3(row, {8'h00, D1[j]});
                end
                {column[j+2], column[j+1], column[j]} = 
                    add3({column[j+2], column[j+1], column[j]}, row);
            end
            {prod[k+3], prod[k+2], prod[k+1], prod[k]} = 
                add4({prod[k+3], prod[k+2], prod[k+1], prod[k]}, column);
        end

        return prod;
        
    endfunction

    function automatic [11:0][3:0] mul6(
        input logic [5:0][3:0] D1, 
        input logic [5:0][3:0] D2
        );

        logic [11:0][3:0] prod = 0;
        logic [2:0][3:0] row = 0;
        logic [7:0][3:0] column = 0;

        for(logic [2:0] k = 0; k < 6; k++) begin
            column = 0;
            for(logic [2:0] j = 0; j < 6; j++) begin
                row = 0;
                for(logic [3:0] i = 0; i < D2[k]; i++) begin
                    row = add3(row, {8'h00, D1[j]});
                end
                {column[j+2], column[j+1], column[j]} = 
                    add3({column[j+2], column[j+1], column[j]}, row);
            end
            {prod[k+6], prod[k+5], prod[k+4], prod[k+3], prod[k+2], prod[k+1], prod[k]} = 
                add7({prod[k+6], prod[k+5], prod[k+4], prod[k+3], prod[k+2], prod[k+1], prod[k]}, column);
        end

        return prod;
        
    endfunction  

endpackage