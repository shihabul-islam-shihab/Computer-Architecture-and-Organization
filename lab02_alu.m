function lab02_alu()
    A = uint8(bin2dec('1010')); % 10 decimal
    B = uint8(bin2dec('0101')); % 5 decimal

    for ctrl = 0:3
        [out, c, z] = alu4(A, B, ctrl);
        fprintf('CTRL=%d OUT=%s C=%d Z=%d SHL=%s\n', ...
            ctrl, dec2bin(out,4), c, z, ...
            dec2bin(bitand(bitshift(out,1),15),4));
    end
end


function [out, c, z] = alu4(a, b, ctrl)
    a = uint8(a);
    b = uint8(b);

    if ctrl == 0
        % ADD
        s = a + b;
        c = s > 15;
        out = bitand(s, 15);

    elseif ctrl == 1
        % SUB: a + (~b + 1), restricted to 4 bits
        b_not = bitand(bitcmp(b), 15);  % invert only 4 bits
        s = a + b_not + 1;
        c = s > 15;
        out = bitand(s, 15);

    elseif ctrl == 2
        % AND
        out = bitand(a, b);
        c = 0;

    else
        % OR
        out = bitor(a, b);
        c = 0;
    end

    z = (out == 0);
end
