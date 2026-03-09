program tictactoe;
uses crt;

var 

board: array[1..9] of char;

move: integer;

currentplayer: char;

counter: integer;

i: integer;

begin

currentplayer := 'X';

gotoxy(2,1);
write('|');
gotoxy(4,1);
write('|');
gotoxy(1,2);
write('-');
gotoxy(2,2);
write('-');
gotoxy(3,2);
write('-');
gotoxy(4,2);
write('-');
gotoxy(5,2);
write('-');
gotoxy(1,4);
write('-');
gotoxy(2,4);
write('-');
gotoxy(3,4);
write('-');
gotoxy(4,4);
write('-');
gotoxy(5,4);
write('-');
gotoxy(2,3);
write('|');
gotoxy(4,3);
write('|');
gotoxy(2,5);
write('|');
gotoxy(4,5);
write('|');




for i := 1 to 9 do
board[i] := ' ';
counter := 0;

repeat

if currentplayer = 'X' then
begin
gotoxy(15,15);
write('current player is X ');
readln(move);
if board[move] = ' ' then
begin
board[move] := currentplayer;
i := move;
case i of
1: gotoxy(1,1);
2: gotoxy(3,1);
3: gotoxy(5,1);
4: gotoxy(1,3);
5: gotoxy(3,3);
6: gotoxy(5,3);
7: gotoxy(1,5);
8: gotoxy(3,5);
9: gotoxy(5,5);
end;
write(currentplayer);
currentplayer := 'O';
counter := counter + 1;
end
else
write('invalid move');
end
else
begin
gotoxy(15,15);
write('current player is O ');
readln(move);
if board[move] = ' ' then
begin
board[move] := currentplayer;
i := move;
case i of
1: gotoxy(1,1);
2: gotoxy(3,1);
3: gotoxy(5,1);
4: gotoxy(1,3);
5: gotoxy(3,3);
6: gotoxy(5,3);
7: gotoxy(1,5);
8: gotoxy(3,5);
9: gotoxy(5,5);
end;
write(currentplayer);
currentplayer := 'X';
counter := counter + 1;
end
else
write('invalid move');
end;


until counter = 9;

end.

