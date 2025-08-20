include Irvine32.inc 
.data 
SCREEN_WIDTH EQU 80                  
SCREEN_HEIGHT EQU 25 
gameTitle BYTE "=== SPACE SHIP BATTLE ===", 0 
pressKeyMsg BYTE "Press any key to start...", 0 
playerX BYTE 40      
playerY BYTE 22      
playerChar BYTE '^'  
LEFT_ARROW EQU 4Bh       
RIGHT_ARROW EQU 4Dh      
SPACEBAR EQU 32          
ESC_KEY EQU 27           
MAX_BULLETS EQU 10       
bulletX BYTE MAX_BULLETS DUP(0)      
bulletY BYTE MAX_BULLETS DUP(0)      
bulletActive BYTE MAX_BULLETS DUP(0)  
bulletChar BYTE '|'          
MAX_ENEMIES EQU 5            
enemyX BYTE MAX_ENEMIES DUP(0)       
enemyY BYTE MAX_ENEMIES DUP(0)       
enemyActive BYTE MAX_ENEMIES DUP(0)  
enemyChar BYTE 'V'           
enemyMoveCounter BYTE 0          
enemyMoveDelay BYTE 15           
enemyDirection BYTE MAX_ENEMIES DUP(1)   
enemyMovePattern BYTE MAX_ENEMIES DUP(0)  
MOVE_UP EQU 0 
MOVE_DOWN EQU 1 
MOVE_LEFT EQU 2 
MOVE_RIGHT EQU 3 
MOVE_UP_LEFT EQU 4 
MOVE_UP_RIGHT EQU 5 
MOVE_DOWN_LEFT EQU 6 
MOVE_DOWN_RIGHT EQU 7 
MAX_DIRECTIONS EQU 8 
randomMoveCounter BYTE 0 
randomMoveDelay BYTE 8           
enemyRandomTimer BYTE MAX_ENEMIES DUP(0)     
gameOver BYTE 0              
gameOverMsg BYTE "GAME OVER! You were hit by enemy fire!", 0 
playAgainMsg BYTE "Press any key to exit...", 0 
MAX_ENEMY_BULLETS EQU 8 
enemyBulletX BYTE MAX_ENEMY_BULLETS DUP(0) 
enemyBulletY BYTE MAX_ENEMY_BULLETS DUP(0) 
enemyBulletActive BYTE MAX_ENEMY_BULLETS DUP(0) 
enemyBulletChar BYTE '*' 
playerScore DWORD 0 
enemiesKilled BYTE 0 
currentLevel BYTE 1 
enemiesNeeded BYTE 5 
scoreMsg BYTE "Score: ", 0 
levelMsg BYTE "Level: ", 0 
killsMsg BYTE " Kills: ", 0 
needMsg BYTE "/", 0 
playerLives BYTE 3 
livesMsg BYTE " Lives: ", 0 
playerHitMsg BYTE "YOU WERE HIT! Lives remaining: ", 0 
hitDisplayTime BYTE 60 
levelCompleteMsg BYTE "LEVEL COMPLETE! Press any key to continue...", 0 
gameWinMsg BYTE "CONGRATULATIONS! You won all levels!", 0 
winMsg BYTE "Press any key to exit...", 0 
level1DisplayMsg BYTE "LEVEL 1: BEGINNER LEVEL", 0 
level2DisplayMsg BYTE "LEVEL 2: INTERMEDIATE LEVEL", 0 
level3DisplayMsg BYTE "LEVEL 3: ADVANCED LEVEL", 0 
MAX_POWERUPS EQU 3 
POWERUP_SPAWN_CHANCE EQU 8 
POWERUP_RAPID_FIRE EQU 1 
POWERUP_EXTRA_LIFE EQU 2 
POWERUP_MULTI_SHOT EQU 3 
RAPID_FIRE_CHAR EQU 'R' 
EXTRA_LIFE_CHAR EQU 'L' 
MULTI_SHOT_CHAR EQU 'M' 
powerupX BYTE MAX_POWERUPS DUP(0) 
powerupY BYTE MAX_POWERUPS DUP(0) 
powerupActive BYTE MAX_POWERUPS DUP(0) 
powerupType BYTE MAX_POWERUPS DUP(0) 
rapidFireActive BYTE 0 
rapidFireTimer BYTE 0 
RAPID_FIRE_DURATION EQU 150 
multiShotActive BYTE 0 
multiShotTimer BYTE 0 
MULTI_SHOT_DURATION EQU 100 
rapidFireMsg BYTE "RAPID FIRE ACTIVATED!", 0 
extraLifeMsg BYTE "EXTRA LIFE!", 0 
multiShotMsg BYTE "MULTI-SHOT ACTIVATED!", 0 
powerupExpiredMsg BYTE "Power-up expired", 0 
finalScoreMsg BYTE "Final Score: ", 0 
totalKillsMsg BYTE "Total Enemies Destroyed: ", 0 
levelReachedMsg BYTE "Highest Level Reached: ", 0 
playTimeMsg BYTE "Congratulations on your performance!", 0 
thankYouMsg BYTE "Thank you; Menu text messages for playing Space Ship Battle!", 0 
totalEnemiesDestroyed DWORD 0 
gameStartTime DWORD 0 
highestLevelReached BYTE 1 
decorativeLine BYTE "========================================", 0 
starLine BYTE "* * * * * * * * * * * * * * * * * * * *", 0 
gameMenuActive BYTE 0 
menuSelection BYTE 0 
menuTitle BYTE "=== GAME MENU ===", 0 
menuOption1 BYTE "Resume Game", 0 
menuOption2 BYTE "Save Game", 0 
menuOption3 BYTE "Load Game", 0 
menuInstructions BYTE "Use UP/DOWN arrows to navigate, ENTER to select", 0 
menuResuming BYTE "Resuming game in 2 seconds...", 0 
menuArrow BYTE ">>", 0 
menuSpaces BYTE "  ", 0 
tempLoadMsg BYTE "Load feature coming in Prompt 3!", 0 
saveFileName BYTE "spaceship_save.dat", 0 
saveSuccessMsg BYTE "Game saved successfully!", 0 
saveErrorMsg BYTE "Error saving game!", 0 
fileHandle DWORD ? 
GAME_STATE_SIZE EQU 200     
loadSuccessMsg BYTE "Game loaded successfully!", 0 
loadErrorMsg BYTE "Error loading game!", 0 
noSaveFileMsg BYTE "No save file found!", 0 
loadingMsg BYTE "Loading game...", 0 
.code 
main proc 
call RunGame 
exit 
main endp 
InitializeGame proc 
call ClearGameScreen 
call DrawPlayer 
call DisplayGameStats 
ret 
InitializeGame endp 
ClearGameScreen proc 
call Clrscr 
mov dl, 0 
mov dh, 0 
call Gotoxy 
ret 
ClearGameScreen endp 
DrawChar proc 
call Gotoxy 
call WriteChar 
ret 
DrawChar endp 
DrawString proc 
call Gotoxy 
call WriteString 
ret 
DrawString endp 
DrawPlayer proc 
mov dl, playerX 
mov dh, playerY 
mov al, playerChar 
call DrawChar 
ret 
DrawPlayer endp 
ErasePlayer proc 
mov dl, playerX 
mov dh, playerY 
mov al, ' ' 
call DrawChar 
ret 
ErasePlayer endp 
MovePlayerLeft proc 
    cmp playerX, 1 
    jle skipMoveLeft 
         
    call ErasePlayer 
     
    dec playerX 
     
    call DrawPlayer 
     
skipMoveLeft: 
    ret 
MovePlayerLeft endp 
 
 
MovePlayerRight proc 
    cmp playerX, 78 
    jge skipMoveRight 
     
    call ErasePlayer 
     
    inc playerX 
     
    call DrawPlayer 
     
skipMoveRight: 
    ret 
MovePlayerRight endp 
 
 
 
FireBullet proc 
    push eax 
    push ebx 
    push ecx 
     
    call FireSingleBullet 
     
    cmp multiShotActive, 1 
    jne exitShoot 
     
    dec playerX 
    call FireSingleBullet 
    inc playerX 
     
    inc playerX 
    call FireSingleBullet 
    dec playerX 
     
exitShoot: 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
FireBullet endp 
 
FireSingleBullet proc 
    push eax 
    push ebx 
    push ecx 
     
    mov ecx, MAX_BULLETS 
    mov ebx, 0 
     
findBulletSlot: 
    cmp bulletActive[ebx], 0 
    je foundSlot 
    inc ebx 
    loop findBulletSlot 
    jmp exitSingleShoot 
     
foundSlot: 
    mov bulletActive[ebx], 1 
     
    mov al, playerX 
    mov bulletX[ebx], al 
    mov al, playerY 
    dec al 
    mov bulletY[ebx], al 
     
    mov dl, bulletX[ebx] 
    mov dh, bulletY[ebx] 
    mov al, bulletChar 
    call DrawChar 
     
exitSingleShoot: 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
FireSingleBullet endp 
 
MoveBullets proc 
    push eax 
    push ebx 
    push ecx 
     
    mov ecx, MAX_BULLETS 
    mov ebx, 0 
     
moveBulletLoop: 
    cmp bulletActive[ebx], 0 
    je nextBullet 
     
    mov dl, bulletX[ebx] 
    mov dh, bulletY[ebx] 
    mov al, ' ' 
    call DrawChar 
     
    dec bulletY[ebx] 
     
    cmp bulletY[ebx], 0 
    jle deactivateBullet 
     
    mov dl, bulletX[ebx] 
    mov dh, bulletY[ebx] 
    mov al, bulletChar 
    call DrawChar 
     
    jmp nextBullet 
     
deactivateBullet: 
    mov bulletActive[ebx], 0 
     
nextBullet: 
    inc ebx 
    loop moveBulletLoop 
     
    pop ecx 
    pop ebx 
    pop eax 
    ret 
MoveBullets endp 
EraseBullet proc 
push eax 
push edx 
cmp bulletActive[ebx], 0 
je skipErase 
mov dl, bulletX[ebx] 
mov dh, bulletY[ebx] 
mov al, ' ' 
call DrawChar 
skipErase: 
pop edx 
pop eax 
ret 
EraseBullet endp 
CheckBulletEnemyCollision proc 
push eax 
push ebx 
push ecx 
push edx 
push esi 
mov ecx, MAX_BULLETS 
mov ebx, 0 
bulletLoop: 
cmp bulletActive[ebx], 0 
je nextBullet 
push ecx 
push ebx 
mov ecx, MAX_ENEMIES 
mov esi, 0 
enemyLoop: 
cmp enemyActive[esi], 0 
je nextEnemy 
     
    mov al, bulletX[ebx] 
    cmp al, enemyX[esi] 
    jne nextEnemy 
     
    mov al, bulletY[ebx] 
    cmp al, enemyY[esi] 
    jne nextEnemy 
     
    call DestroyBulletEnemyPair 
    jmp bulletDestroyed 
     
nextEnemy: 
    inc esi 
    loop enemyLoop 
     
bulletDestroyed: 
    pop ebx 
    pop ecx 
    jmp nextBullet 
     
nextBullet: 
    inc ebx 
    loop bulletLoop 
     
    pop esi 
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
CheckBulletEnemyCollision endp 
 
DestroyBulletEnemyPair proc 
    push eax 
    push edx 
     
    mov dl, bulletX[ebx] 
    mov dh, bulletY[ebx] 
    mov al, ' ' 
    call DrawChar 
    mov bulletActive[ebx], 0 
     
    mov dl, enemyX[esi] 
    mov dh, enemyY[esi] 
    mov al, ' ' 
    call DrawChar 
    mov enemyActive[esi], 0 
     
    call UpdateScore 
    pop edx 
    pop eax 
    ret 
DestroyBulletEnemyPair endp 
 
SpawnEnemy proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov ecx, MAX_ENEMIES 
    mov ebx, 0 
     
findEnemySlot: 
    cmp enemyActive[ebx], 0 
    je foundEnemySlot 
     
    inc ebx 
    loop findEnemySlot 
     
    jmp exitSpawn 
     
foundEnemySlot: 
    mov enemyActive[ebx], 1 
     
    call GenerateRandomX 
    mov enemyX[ebx], al 
     
    mov enemyY[ebx], 1 
     
    call InitializeEnemyMovement 
     
    mov dl, enemyX[ebx] 
    mov dh, enemyY[ebx] 
    mov al, enemyChar 
    call DrawChar 
     
exitSpawn: 
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
SpawnEnemy endp 
InitializeEnemyMovement proc 
    push eax 
     
    mov eax, 2 
    call RandomRange 
    cmp eax, 0 
    je setLeftDirection 
     
    mov enemyDirection[ebx], 1 
    jmp setPattern 
     
setLeftDirection: 
    mov enemyDirection[ebx], -1 
     
setPattern: 
    cmp currentLevel, 1 
    je straightPattern 
    cmp currentLevel, 2 
    je sideToSidePattern 
    cmp currentLevel, 3 
    je randomPattern 
     
straightPattern: 
    mov enemyMovePattern[ebx], 0 
    jmp exitInit 
     
sideToSidePattern: 
    mov enemyMovePattern[ebx], 1 
    jmp exitInit 
     
randomPattern: 
    mov enemyMovePattern[ebx], 2 
    mov enemyRandomTimer[ebx], 0 
    jmp exitInit 
     
exitInit: 
    pop eax 
    ret 
InitializeEnemyMovement endp 
 
MoveEnemySideToSide proc 
    push eax 
    push edx 
     
    movsx eax, enemyDirection[ebx] 
    movzx edx, enemyX[ebx] 
     
    add edx, eax 
     
    cmp edx, 1 
    jle reverseToRight 
     
    cmp edx, 78 
    jge reverseToLeft 
     
    mov enemyX[ebx], dl 
    jmp exitSideMove 
     
reverseToRight: 
    mov enemyDirection[ebx], 1 
    mov enemyX[ebx], 2 
    jmp exitSideMove 
     
reverseToLeft: 
    mov enemyDirection[ebx], -1 
    mov enemyX[ebx], 77 
    jmp exitSideMove 
     
exitSideMove: 
    pop edx 
    pop eax 
    ret 
MoveEnemySideToSide endp 
 
MoveEnemyRandomly proc 
    push eax 
    push edx 
    push ecx 
     
    inc enemyRandomTimer[ebx] 
     
    mov al, enemyRandomTimer[ebx] 
    cmp al, randomMoveDelay 
    jl useCurrentDirection 
     
    mov enemyRandomTimer[ebx], 0 
    mov eax, MAX_DIRECTIONS 
    call RandomRange 
    mov enemyMovePattern[ebx], al 
     
useCurrentDirection: 
    movzx edx, enemyX[ebx] 
    movzx ecx, enemyY[ebx] 
     
    movzx eax, enemyMovePattern[ebx] 
    cmp eax, MOVE_UP 
    je moveUp 
    cmp eax, MOVE_DOWN 
    je moveDown 
    cmp eax, MOVE_LEFT 
    je moveLeft 
    cmp eax, MOVE_RIGHT 
    je moveRight 
    cmp eax, MOVE_UP_LEFT 
    je moveUpLeft 
    cmp eax, MOVE_UP_RIGHT 
    je moveUpRight 
    cmp eax, MOVE_DOWN_LEFT 
    je moveDownLeft 
    cmp eax, MOVE_DOWN_RIGHT 
    je moveDownRight 
    jmp moveDown 
     
moveUp: 
    cmp ecx, 2 
    jle moveDown 
    dec ecx 
    jmp updatePosition 
     
moveDown: 
    inc ecx 
    jmp updatePosition 
     
moveLeft: 
    cmp edx, 2 
    jle moveRight 
    dec edx 
    jmp updatePosition 
     
moveRight: 
    cmp edx, 77 
    jge moveLeft 
    inc edx 
    jmp updatePosition 
     
moveUpLeft: 
    cmp ecx, 2 
    jle moveDownLeft 
    cmp edx, 2 
    jle moveUpRight 
    dec ecx 
    dec edx 
    jmp updatePosition 
     
moveUpRight: 
    cmp ecx, 2 
    jle moveDownRight 
    cmp edx, 77 
    jge moveUpLeft 
    dec ecx 
    inc edx 
    jmp updatePosition 
     
moveDownLeft: 
    cmp edx, 2 
    jle moveDownRight 
    inc ecx 
    dec edx 
    jmp updatePosition 
     
moveDownRight: 
    cmp edx, 77 
    jge moveDownLeft 
    inc ecx 
    inc edx 
    jmp updatePosition 
     
updatePosition: 
    mov enemyX[ebx], dl 
mov enemyY[ebx], cl 
pop ecx 
pop edx 
pop eax 
ret 
MoveEnemyRandomly endp 
TrySpawnEnemy proc 
push eax 
cmp currentLevel, 1 
je level1Spawn 
cmp currentLevel, 2 
je level2Spawn 
cmp currentLevel, 3 
je level3Spawn 
jmp noSpawn 
level1Spawn: 
mov eax, 100 
call RandomRange 
cmp eax, 15 
jl spawnNewEnemy 
jmp noSpawn 
level2Spawn: 
mov eax, 100 
call RandomRange 
cmp eax, 40 
jl spawnNewEnemy 
jmp noSpawn 
level3Spawn: 
mov eax, 100 
call RandomRange 
cmp eax, 50 
jl spawnNewEnemy 
jmp noSpawn 
spawnNewEnemy: 
call SpawnEnemy 
noSpawn: 
    pop eax 
    ret 
TrySpawnEnemy endp 
 
MoveEnemies proc 
    push eax 
    push ebx 
    push ecx 
     
    inc enemyMoveCounter 
     
    mov al, enemyMoveCounter 
    cmp al, enemyMoveDelay 
    jl skipEnemyMovement 
     
    mov enemyMoveCounter, 0 
     
    mov ecx, MAX_ENEMIES 
    mov ebx, 0 
     
moveEnemyLoop: 
    cmp enemyActive[ebx], 0 
    je nextEnemy 
     
    mov dl, enemyX[ebx] 
    mov dh, enemyY[ebx] 
    mov al, ' ' 
    call DrawChar 
     
    cmp enemyMovePattern[ebx], 0 
    je moveStraightDown 
    cmp enemyMovePattern[ebx], 1 
    je moveSideToSideDown 
    cmp enemyMovePattern[ebx], 2 
    je moveRandom 
    jmp moveStraightDown 
     
moveStraightDown: 
    inc enemyY[ebx] 
    jmp checkBoundaries 
     
moveSideToSideDown: 
    call MoveEnemySideToSide 
    inc enemyY[ebx] 
    jmp checkBoundaries 
     
moveRandom: 
    call MoveEnemyRandomly 
    jmp checkBoundaries 
 
checkBoundaries: 
    cmp enemyY[ebx], 25 
    jge deactivateEnemy 
 
    mov dl, enemyX[ebx] 
    mov dh, enemyY[ebx] 
    mov al, enemyChar 
    call DrawChar 
     
    jmp nextEnemy 
     
deactivateEnemy: 
    mov enemyActive[ebx], 0 
     
nextEnemy: 
    inc ebx 
    dec ecx 
    jnz moveEnemyLoop 
     
skipEnemyMovement: 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
MoveEnemies endp 
 
DrawEnemy proc 
    push eax 
    push edx 
     
    cmp enemyActive[ebx], 0 
    je skipDraw 
     
    mov dl, enemyX[ebx] 
    mov dh, enemyY[ebx] 
    mov al, enemyChar 
    call DrawChar 
     
skipDraw: 
pop edx 
pop eax 
ret 
DrawEnemy endp 
EraseEnemy proc 
push eax 
push edx 
cmp enemyActive[ebx], 0 
je skipErase 
mov dl, enemyX[ebx] 
mov dh, enemyY[ebx] 
mov al, ' ' 
call DrawChar 
skipErase: 
pop edx 
pop eax 
ret 
EraseEnemy endp 
CheckEnemyReachedBottom proc 
push eax 
push ebx 
push ecx 
mov ecx, MAX_ENEMIES 
mov ebx, 0 
checkEnemyLoop: 
cmp enemyActive[ebx], 0 
je nextEnemyCheck 
cmp enemyY[ebx], 22 
jge enemyReachedBottom 
nextEnemyCheck: 
inc ebx 
loop checkEnemyLoop 
jmp exitCheck 
enemyReachedBottom: 
mov gameOver, 1 
exitCheck: 
pop ecx 
pop ebx 
pop eax 
ret 
CheckEnemyReachedBottom endp 
DisplayGameOver proc 
call Clrscr 
mov eax, red + (black * 16) 
call SetTextColor 
mov dl, 20 
mov dh, 10 
call Gotoxy 
mov edx, OFFSET gameOverMsg 
call WriteString 
mov dl, 30 
mov dh, 12 
call Gotoxy 
mov edx, OFFSET playAgainMsg 
call WriteString 
call ReadKey 
ret 
DisplayGameOver endp 
EnemyShoot proc 
push eax 
push ebx 
push ecx 
push esi 
mov ecx, MAX_ENEMIES 
mov ebx, 0 
enemyShootLoop: 
    cmp enemyActive[ebx], 0 
    je nextEnemyShoot 
     
    cmp currentLevel, 1 
    je level1Shoot 
    cmp currentLevel, 2 
    je level2Shoot 
    cmp currentLevel, 3 
    je level3Shoot 
    jmp nextEnemyShoot 
     
level1Shoot: 
    mov eax, 100 
    call RandomRange 
    cmp eax, 2 
    jl createEnemyBullet 
    jmp nextEnemyShoot 
     
level2Shoot: 
    mov eax, 100 
    call RandomRange 
    cmp eax, 5 
    jl createEnemyBullet 
    jmp nextEnemyShoot 
     
level3Shoot: 
    mov eax, 100 
    call RandomRange 
    cmp eax, 8 
    jl createEnemyBullet 
    jmp nextEnemyShoot 
     
createEnemyBullet: 
    push ebx 
    call FindEnemyBulletSlot 
    cmp esi, -1 
    je noSlotAvailable 
     
    mov enemyBulletActive[esi], 1 
     
    mov al, enemyX[ebx] 
    mov enemyBulletX[esi], al 
     
    mov al, enemyY[ebx] 
    inc al 
    mov enemyBulletY[esi], al 
     
    mov dl, enemyBulletX[esi] 
    mov dh, enemyBulletY[esi] 
    mov al, enemyBulletChar 
    call DrawChar 
     
noSlotAvailable: 
    pop ebx 
     
nextEnemyShoot: 
    inc ebx 
    dec ecx 
    jnz enemyShootLoop 
    pop esi 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
EnemyShoot endp 
 
FindEnemyBulletSlot proc 
    push eax 
    push ecx 
     
    mov ecx, MAX_ENEMY_BULLETS 
    mov esi, 0 
     
findSlotLoop: 
    cmp enemyBulletActive[esi], 0 
    je slotFound 
     
    inc esi 
    loop findSlotLoop 
     
    mov esi, -1 
    jmp exitFind 
     
slotFound: 
     
exitFind: 
    pop ecx 
    pop eax 
    ret 
FindEnemyBulletSlot endp 
 
MoveEnemyBullets proc 
    push eax 
    push ebx 
    push ecx 
     
    mov ecx, MAX_ENEMY_BULLETS 
    mov ebx, 0 
     
moveEnemyBulletLoop: 
    cmp enemyBulletActive[ebx], 0 
    je nextEnemyBullet 
     
    mov dl, enemyBulletX[ebx] 
    mov dh, enemyBulletY[ebx] 
    mov al, ' ' 
    call DrawChar 
     
    inc enemyBulletY[ebx] 
     
    cmp enemyBulletY[ebx], 24 
    jge deactivateEnemyBullet 
     
    mov dl, enemyBulletX[ebx] 
    mov dh, enemyBulletY[ebx] 
    mov al, enemyBulletChar 
    call DrawChar 
     
    jmp nextEnemyBullet 
     
deactivateEnemyBullet: 
    mov enemyBulletActive[ebx], 0 
     
nextEnemyBullet: 
    inc ebx 
    loop moveEnemyBulletLoop 
     
    pop ecx 
    pop ebx 
    pop eax 
    ret 
MoveEnemyBullets endp 
CheckEnemyBulletPlayerCollision proc 
push eax 
push ebx 
push ecx 
mov ecx, MAX_ENEMY_BULLETS 
mov ebx, 0 
enemyBulletCollisionLoop: 
cmp enemyBulletActive[ebx], 0 
je nextEnemyBulletCheck 
mov al, enemyBulletX[ebx] 
cmp al, playerX 
jne nextEnemyBulletCheck 
mov al, enemyBulletY[ebx] 
cmp al, playerY 
jne nextEnemyBulletCheck 
call PlayerHitByBullet 
jmp exitCollisionCheck 
nextEnemyBulletCheck: 
inc ebx 
loop enemyBulletCollisionLoop 
exitCollisionCheck: 
pop ecx 
pop ebx 
pop eax 
ret 
CheckEnemyBulletPlayerCollision endp 
PlayerHitByBullet proc 
push eax 
push edx 
mov dl, enemyBulletX[ebx] 
mov dh, enemyBulletY[ebx] 
mov al, ' ' 
call DrawChar 
mov enemyBulletActive[ebx], 0 
dec playerLives 
cmp playerLives, 0 
jle setGameOver 
call ShowPlayerHit 
call DisplayGameStats 
jmp continueGame 
setGameOver: 
mov gameOver, 1 
continueGame: 
pop edx 
pop eax 
ret 
PlayerHitByBullet endp 
ShowPlayerHit proc 
push eax 
push edx 
mov eax, red + (black * 16) 
call SetTextColor 
mov dl, 15 
mov dh, 15 
call Gotoxy 
mov edx, OFFSET playerHitMsg 
call WriteString 
movzx eax, playerLives 
call WriteDec 
mov eax, 1000 
call Delay 
mov dl, 15 
mov dh, 15 
call Gotoxy 
mov ecx, 40 
clearHitMsg: 
mov al, ' ' 
call WriteChar 
    loop clearHitMsg 
     
    mov eax, white + (black * 16) 
    call SetTextColor 
     
    pop edx 
    pop eax 
    ret 
ShowPlayerHit endp 
 
UpdateScore proc 
    push eax 
     
    add playerScore, 10 
     
    inc enemiesKilled 
    inc totalEnemiesDestroyed 
 
    call DisplayGameStats 
     
    pop eax 
    ret 
UpdateScore endp 
 
DisplayGameStats proc 
    push eax 
    push edx 
     
    mov dl, 2 
    mov dh, 0 
    call Gotoxy 
    mov edx, OFFSET scoreMsg 
    call WriteString 
    mov eax, playerScore 
    call WriteDec 
     
    mov dl, 20 
    mov dh, 0 
    call Gotoxy 
    mov edx, OFFSET levelMsg 
    call WriteString 
    movzx eax, currentLevel 
    call WriteDec 
     
    mov dl, 35 
    mov dh, 0 
    call Gotoxy 
    mov edx, OFFSET killsMsg 
    call WriteString 
    movzx eax, enemiesKilled 
    call WriteDec 
    mov edx, OFFSET needMsg 
    call WriteString 
    movzx eax, enemiesNeeded 
    call WriteDec 
     
    mov dl, 55 
    mov dh, 0 
    call Gotoxy 
    mov edx, OFFSET livesMsg 
    call WriteString 
    movzx eax, playerLives 
    call WriteDec 
     
    pop edx 
    pop eax 
    ret 
DisplayGameStats endp 
 
CheckLevelComplete proc 
    push eax 
     
    mov al, enemiesKilled 
    cmp al, enemiesNeeded 
    jl notComplete 
     
    cmp currentLevel, 3 
    jge gameComplete 
     
    call AdvanceToNextLevel 
    jmp exitCheck 
     
gameComplete: 
    call DisplayEnhancedGameWin 
    ret 
     
notComplete: 
     
exitCheck: 
    pop eax 
    ret 
CheckLevelComplete endp 
 
AdvanceToNextLevel proc 
    push eax 
     
    call DisplayLevelComplete 
     
    inc currentLevel 
    mov al, currentLevel 
    mov highestLevelReached, al 
     
    mov enemiesKilled, 0 
     
    call DisplayCurrentLevel 
     
    cmp currentLevel, 2 
    je setLevel2 
    cmp currentLevel, 3 
    je setLevel3 
    jmp levelSet 
     
setLevel2: 
    mov enemiesNeeded, 10 
    jmp levelSet 
     
setLevel3: 
    mov enemiesNeeded, 15 
    jmp levelSet 
     
levelSet: 
    call ClearAllEntities 
     
    call DrawPlayer 
    call DisplayGameStats 
     
    pop eax 
    ret 
AdvanceToNextLevel endp 
 
DisplayLevelComplete proc 
    call Clrscr 
     
    mov eax, green + (black * 16) 
    call SetTextColor 
     
    mov dl, 15 
    mov dh, 10 
    call Gotoxy 
    mov edx, OFFSET levelCompleteMsg 
    call WriteString 
     
    call ReadKey 
     
    call ClearGameScreen 
     
    mov eax, white + (black * 16) 
    call SetTextColor 
     
    call DrawPlayer 
     
    ret 
DisplayLevelComplete endp 
 
DisplayGameWin proc 
    call Clrscr 
     
    mov eax, yellow + (black * 16) 
    call SetTextColor 
     
    mov dl, 10 
    mov dh, 10 
    call Gotoxy 
    mov edx, OFFSET gameWinMsg 
    call WriteString 
     
    mov dl, 25 
    mov dh, 12 
    call Gotoxy 
    mov edx, OFFSET winMsg 
    call WriteString 
     
    call ReadKey 
     
    exit 
     
    ret 
DisplayGameWin endp 
 
ClearAllEntities proc 
    push eax 
    push ebx 
    push ecx 
     
    mov ecx, MAX_ENEMIES 
    mov ebx, 0 
     
clearEnemyLoop: 
    mov enemyActive[ebx], 0 
    inc ebx 
    loop clearEnemyLoop 
     
    mov ecx, MAX_BULLETS 
    mov ebx, 0 
     
clearBulletLoop: 
    mov bulletActive[ebx], 0 
    inc ebx 
    loop clearBulletLoop 
     
    mov ecx, MAX_ENEMY_BULLETS 
    mov ebx, 0 
     
clearEnemyBulletLoop: 
    mov enemyBulletActive[ebx], 0 
    inc ebx 
    loop clearEnemyBulletLoop 
    call ResetEnemyMovementData 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
ClearAllEntities endp 
 
ResetEnemyMovementData proc 
    push eax 
    push ebx 
    push ecx 
     
    mov ecx, MAX_ENEMIES 
    mov ebx, 0 
     
resetMovementLoop: 
    mov enemyDirection[ebx], 1 
    mov enemyMovePattern[ebx], 0 
    inc ebx 
    loop resetMovementLoop 
    mov ecx, MAX_ENEMIES 
    mov ebx, 0 
     
resetRandomTimers: 
    mov enemyRandomTimer[ebx], 0 
    inc ebx 
    loop resetRandomTimers 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
ResetEnemyMovementData endp 
 
GenerateRandomX proc 
    push ebx 
    push ecx 
     
    mov eax, 78 
    call RandomRange 
    inc eax 
     
    pop ecx 
    pop ebx 
    ret 
GenerateRandomX endp 
GenerateRandomXInRange proc 
    push ebx 
    push ecx 
    push edx 
     
    movzx eax, bh 
    movzx edx, bl 
    sub eax, edx 
    inc eax 
     
    call RandomRange 
    add al, bl 
     
    pop edx 
    pop ecx 
    pop ebx 
    ret 
GenerateRandomXInRange endp 
 
GameDelay proc 
    push eax 
     
    call Delay 
     
    pop eax 
    ret 
GameDelay endp 
 
SetGameSpeed proc 
    push eax 
     
    cmp currentLevel, 1 
    je level1Speed 
    cmp currentLevel, 2 
    je level2Speed 
    cmp currentLevel, 3 
    je level3Speed 
     
level1Speed: 
    mov enemyMoveDelay, 18 
    jmp applyDelay 
     
level2Speed: 
    mov enemyMoveDelay, 22 
    jmp applyDelay 
     
level3Speed: 
    mov enemyMoveDelay, 22 
    mov randomMoveDelay, 6 
    jmp applyDelay 
     
applyDelay: 
    mov eax, 50 
    call GameDelay 
     
    pop eax 
    ret 
SetGameSpeed endp 
 
ResetLevel proc 
    push eax 
    push ebx 
    push ecx 
     
    call ClearAllEntities 
     
    mov playerX, 40 
    mov playerY, 22 
     
    mov gameOver, 0 
     
    call ClearGameScreen 
     
    call DrawPlayer 
     
    call DisplayGameStats 
     
    pop ecx 
    pop ebx 
    pop eax 
    ret 
ResetLevel endp 
 
ResetGame proc 
    push eax 
    push ebx 
    push ecx 
     
    mov playerScore, 0 
    mov enemiesKilled, 0 
    mov currentLevel, 1 
    mov enemiesNeeded, 5 
    mov playerLives, 3 
 
    mov gameOver, 0 
     
    call ResetLevel 
     
    pop ecx 
    pop ebx 
    pop eax 
    ret 
ResetGame endp 
 
InitializeLevel proc 
    push eax 
    push ebx 
    push ecx 
     
    mov currentLevel, al 
     
    call DisplayCurrentLevel 
     
    cmp al, 1 
    je initLevel1 
    cmp al, 2 
    je initLevel2 
    cmp al, 3 
    je initLevel3 
    jmp initComplete 
     
initLevel1: 
    mov enemiesNeeded, 5 
    jmp initComplete 
     
initLevel2: 
    mov enemiesNeeded, 10 
    jmp initComplete 
     
initLevel3: 
    mov enemiesNeeded, 15 
    jmp initComplete 
     
initComplete: 
    mov enemiesKilled, 0 
     
    call ResetLevel 
     
    pop ecx 
    pop ebx 
    pop eax 
    ret 
InitializeLevel endp 
 
RunGame proc 
    call ShowGameIntro 
     
    mov al, 1 
    call InitializeLevel 
     
gameLoop: 
    cmp gameOver, 1 
    je endGame 
     
    cmp gameMenuActive, 1 
    je gameLoop 
     
    call HandleInput 
     
    call MoveBullets 
    call MoveEnemies 
    call MoveEnemyBullets 
    call MovePowerups 
    call UpdatePowerupTimers 
     
    call EnemyShoot 
    call TrySpawnEnemy 
    call TrySpawnPowerup 
     
    call CheckBulletEnemyCollision 
    call CheckEnemyBulletPlayerCollision 
    call CheckEnemyReachedBottom 
    call CheckPowerupCollision 
 
    call CheckLevelComplete 
    call DisplayGameStats 
     
    call SetGameSpeed 
     
    jmp gameLoop 
     
endGame: 
    call DisplayEnhancedGameOver 
    ret 
RunGame endp 
 
ShowGameIntro proc 
    call Clrscr 
     
    mov eax, white + (black * 16) 
    call SetTextColor 
     
    mov dl, 27 
    mov dh, 2 
    call Gotoxy 
    mov edx, OFFSET gameTitle 
    call WriteString 
     
    mov dl, 27 
    mov dh, 12 
    call Gotoxy 
    mov edx, OFFSET pressKeyMsg 
    call WriteString 
     
    call ReadKey 
     
    call ClearGameScreen 
     
    ret 
ShowGameIntro endp 
 
DisplayCurrentLevel proc 
    push eax 
    push edx 
     
    call Clrscr 
     
    mov eax, yellow + (black * 16) 
    call SetTextColor 
     
    cmp currentLevel, 1 
    je showLevel1 
    cmp currentLevel, 2 
    je showLevel2 
    cmp currentLevel, 3 
    je showLevel3 
    jmp exitDisplay 
     
showLevel1: 
    mov dl, 27 
    mov dh, 12 
    call Gotoxy 
    mov edx, OFFSET level1DisplayMsg 
    call WriteString 
    jmp showDelay 
     
showLevel2: 
    mov dl, 25 
    mov dh, 12 
    call Gotoxy 
    mov edx, OFFSET level2DisplayMsg 
    call WriteString 
    jmp showDelay 
     
showLevel3: 
    mov dl, 26 
    mov dh, 12 
    call Gotoxy 
    mov edx, OFFSET level3DisplayMsg 
    call WriteString 
    jmp showDelay 
     
showDelay: 
    mov eax, 2000 
    call Delay 
     
    call ClearGameScreen 
     
    mov eax, white + (black * 16) 
    call SetTextColor 
     
exitDisplay: 
    pop edx 
    pop eax 
    ret 
DisplayCurrentLevel endp 
 
TrySpawnPowerup proc 
    push eax 
    push ebx 
     
    mov eax, 100 
    call RandomRange 
    cmp eax, POWERUP_SPAWN_CHANCE 
    jge noPowerupSpawn 
     
    call FindPowerupSlot 
    cmp ebx, -1 
    je noPowerupSpawn 
     
    mov powerupActive[ebx], 1 
     
    call GenerateRandomX 
    mov powerupX[ebx], al 
    mov powerupY[ebx], 1 
     
    mov eax, 3 
    call RandomRange 
    inc eax 
    mov powerupType[ebx], al 
     
    call DrawPowerup 
     
noPowerupSpawn: 
    pop ebx 
    pop eax 
    ret 
TrySpawnPowerup endp 
 
FindPowerupSlot proc 
    push eax 
    push ecx 
     
    mov ecx, MAX_POWERUPS 
    mov ebx, 0 
     
findSlotLoop: 
    cmp powerupActive[ebx], 0 
    je slotFound 
    inc ebx 
    loop findSlotLoop 
     
    mov ebx, -1 
    jmp exitFind 
     
slotFound: 
     
exitFind: 
    pop ecx 
    pop eax 
    ret 
FindPowerupSlot endp 
 
DrawPowerup proc 
    push eax 
    push edx 
     
    cmp powerupActive[ebx], 0 
    je skipDraw 
     
    mov dl, powerupX[ebx] 
    mov dh, powerupY[ebx] 
    call Gotoxy 
     
    mov al, powerupType[ebx] 
    cmp al, POWERUP_RAPID_FIRE 
    je drawRapidFire 
    cmp al, POWERUP_EXTRA_LIFE 
    je drawExtraLife 
    cmp al, POWERUP_MULTI_SHOT 
    je drawMultiShot 
    jmp skipDraw 
     
drawRapidFire: 
    mov al, RAPID_FIRE_CHAR 
    jmp drawChar1 
     
drawExtraLife: 
    mov al, EXTRA_LIFE_CHAR 
    jmp drawChar1 
     
drawMultiShot: 
    mov al, MULTI_SHOT_CHAR 
    jmp drawChar1 
     
drawChar1: 
    call WriteChar 
     
skipDraw: 
    pop edx 
    pop eax 
    ret 
DrawPowerup endp 
 
MovePowerups proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov ecx, MAX_POWERUPS 
    mov ebx, 0 
     
movePowerupLoop: 
    cmp powerupActive[ebx], 0 
    je nextPowerup 
     
    mov dl, powerupX[ebx] 
    mov dh, powerupY[ebx] 
    call Gotoxy 
    mov al, ' ' 
    call WriteChar 
     
    inc powerupY[ebx] 
     
    cmp powerupY[ebx], 24 
    jge deactivatePowerup 
     
    call DrawPowerup 
    jmp nextPowerup 
     
deactivatePowerup: 
    mov powerupActive[ebx], 0 
     
nextPowerup: 
    inc ebx 
    dec ecx 
    jnz movePowerupLoop 
     
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
MovePowerups endp 
 
CheckPowerupCollision proc 
    push eax 
    push ebx 
    push ecx 
     
    mov ecx, MAX_POWERUPS 
    mov ebx, 0 
     
checkPowerupLoop: 
    cmp powerupActive[ebx], 0 
    je nextPowerupCheck 
     
    mov al, powerupX[ebx] 
    cmp al, playerX 
    jne nextPowerupCheck 
     
    mov al, powerupY[ebx] 
    cmp al, playerY 
    jne nextPowerupCheck 
     
    call CollectPowerup 
    jmp exitCheck 
     
nextPowerupCheck: 
    inc ebx 
    dec ecx 
    jnz checkPowerupLoop 
     
exitCheck: 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
CheckPowerupCollision endp 
 
CollectPowerup proc 
    push eax 
    push edx 
     
    mov dl, powerupX[ebx] 
    mov dh, powerupY[ebx] 
    call Gotoxy 
    mov al, ' ' 
    call WriteChar 
     
    mov al, powerupType[ebx] 
    cmp al, POWERUP_RAPID_FIRE 
    je activateRapidFire 
    cmp al, POWERUP_EXTRA_LIFE 
    je activateExtraLife 
    cmp al, POWERUP_MULTI_SHOT 
    je activateMultiShot 
    jmp deactivatePowerup 
     
activateRapidFire: 
    mov rapidFireActive, 1 
    mov rapidFireTimer, RAPID_FIRE_DURATION 
    call ShowPowerupMessage 
    jmp deactivatePowerup 
     
activateExtraLife: 
    inc playerLives 
    call ShowPowerupMessage 
    jmp deactivatePowerup 
     
activateMultiShot: 
    mov multiShotActive, 1 
    mov multiShotTimer, MULTI_SHOT_DURATION 
    call ShowPowerupMessage 
    jmp deactivatePowerup 
     
deactivatePowerup: 
    mov powerupActive[ebx], 0 
     
    pop edx 
    pop eax 
    ret 
CollectPowerup endp 
 
ShowPowerupMessage proc 
    push eax 
    push edx 
     
    mov dl, 25 
    mov dh, 10 
    call Gotoxy 
     
    cmp al, POWERUP_RAPID_FIRE 
    je showRapidMsg 
    cmp al, POWERUP_EXTRA_LIFE 
    je showLifeMsg 
    cmp al, POWERUP_MULTI_SHOT 
    je showMultiMsg 
    jmp exitShow 
     
showRapidMsg: 
    mov edx, OFFSET rapidFireMsg 
    jmp showMsg 
     
showLifeMsg: 
    mov edx, OFFSET extraLifeMsg 
    jmp showMsg 
     
showMultiMsg: 
    mov edx, OFFSET multiShotMsg 
    jmp showMsg 
     
showMsg: 
    call WriteString 
     
    mov eax, 1000 
    call Delay 
     
    mov dl, 25 
    mov dh, 10 
    call Gotoxy 
    mov ecx, 25 
    clearMsg: 
        mov al, ' ' 
        call WriteChar 
        loop clearMsg 
     
exitShow: 
    pop edx 
    pop eax 
    ret 
ShowPowerupMessage endp 
 
UpdatePowerupTimers proc 
    push eax 
     
    cmp rapidFireActive, 1 
    jne checkMultiShot 
    dec rapidFireTimer 
cmp rapidFireTimer, 0 
jg checkMultiShot 
mov rapidFireActive, 0 
checkMultiShot: 
cmp multiShotActive, 1 
jne exitTimers 
dec multiShotTimer 
cmp multiShotTimer, 0 
jg exitTimers 
mov multiShotActive, 0 
exitTimers: 
pop eax 
ret 
UpdatePowerupTimers endp 
DisplayEnhancedGameOver proc 
call Clrscr 
mov eax, red + (black * 16) 
call SetTextColor 
mov dl, 20 
mov dh, 2 
call Gotoxy 
mov edx, OFFSET decorativeLine   
call WriteString 
mov dl, 27 
mov dh, 4 
call Gotoxy 
mov edx, OFFSET gameOverMsg 
call WriteString 
mov dl, 20 
mov dh, 6 
call Gotoxy 
mov edx, OFFSET starLine 
call WriteString 
mov eax, yellow + (black * 16) 
call SetTextColor 
mov dl, 25 
mov dh, 8 
call Gotoxy 
mov edx, OFFSET finalScoreMsg 
call WriteString 
mov eax, playerScore 
call WriteDec 
mov dl, 22 
mov dh, 10 
call Gotoxy 
mov edx, OFFSET totalKillsMsg 
call WriteString 
mov eax, totalEnemiesDestroyed 
call WriteDec 
mov dl, 24 
mov dh, 12 
call Gotoxy 
mov edx, OFFSET levelReachedMsg 
call WriteString 
movzx eax, highestLevelReached 
call WriteDec 
mov eax, white + (black * 16) 
call SetTextColor 
mov dl, 15 
mov dh, 14 
call Gotoxy 
mov edx, OFFSET playTimeMsg 
call WriteString 
mov dl, 18 
mov dh, 16 
call Gotoxy 
mov edx, OFFSET thankYouMsg 
call WriteString 
mov dl, 20 
mov dh, 18 
call Gotoxy 
mov edx, OFFSET decorativeLine 
call WriteString 
     
    mov dl, 30 
    mov dh, 20 
    call Gotoxy 
    mov edx, OFFSET playAgainMsg 
    call WriteString 
     
    call ReadKey 
    ret 
DisplayEnhancedGameOver endp 
 
DisplayEnhancedGameWin proc 
    call Clrscr 
     
    mov eax, green + (black * 16) 
    call SetTextColor 
     
    mov dl, 8 
    mov dh, 4 
    call Gotoxy 
    mov edx, OFFSET gameWinMsg 
    call WriteString 
     
    mov eax, yellow + (black * 16) 
    call SetTextColor 
     
    mov dl, 25 
    mov dh, 8 
    call Gotoxy 
    mov edx, OFFSET finalScoreMsg 
    call WriteString 
    mov eax, playerScore 
    call WriteDec 
     
    mov dl, 22 
    mov dh, 10 
    call Gotoxy 
    mov edx, OFFSET totalKillsMsg 
    call WriteString 
    mov eax, totalEnemiesDestroyed 
    call WriteDec 
     
    mov dl, 18 
    mov dh, 14 
    call Gotoxy 
    mov edx, OFFSET thankYouMsg 
    call WriteString 
     
    mov dl, 25 
    mov dh, 16 
    call Gotoxy 
    mov edx, OFFSET winMsg 
    call WriteString 
     
    call ReadKey 
    ret 
DisplayEnhancedGameWin endp 
 
HandleInput proc 
    mov eax, 0 
    call ReadKey 
    jz noInput 
     
    cmp ah, LEFT_ARROW 
    je moveLeft 
     
    cmp ah, RIGHT_ARROW 
    je moveRight 
     
    cmp al, SPACEBAR 
    je shootBullet 
     
    cmp al, ESC_KEY 
    je showMenu 
     
    jmp noInput 
     
moveLeft: 
    call MovePlayerLeft 
    jmp noInput 
     
moveRight: 
    call MovePlayerRight 
    jmp noInput 
     
shootBullet: 
    call FireBullet 
    jmp noInput 
     
showMenu: 
    call ShowInGameMenu 
    jmp noInput 
 
exitGame: 
    exit 
     
noInput: 
    ret 
HandleInput endp 
 
ShowInGameMenu proc 
    mov gameMenuActive, 1 
    mov menuSelection, 0 
     
    call DrawMenu 
     
menuLoop: 
    call ReadKey 
     
    cmp ah, 48h 
    je menuUp 
     
    cmp ah, 50h 
    je menuDown 
     
    cmp al, 13 
    je menuSelect 
     
    cmp al, 27 
    je menuResume 
     
    jmp menuLoop 
     
menuUp: 
    cmp menuSelection, 0 
    je wrapToBottom 
    dec menuSelection 
    jmp updateMenu 
     
wrapToBottom: 
    mov menuSelection, 2 
    jmp updateMenu 
     
menuDown: 
    cmp menuSelection, 2 
    je wrapToTop 
    inc menuSelection 
    jmp updateMenu 
     
wrapToTop: 
    mov menuSelection, 0 
    jmp updateMenu 
     
updateMenu: 
    call DrawMenu 
    jmp menuLoop 
     
menuSelect: 
    cmp menuSelection, 0 
    je menuResume 
    cmp menuSelection, 1 
    je menuSave 
    cmp menuSelection, 2 
    je menuLoad 
    jmp menuLoop 
     
menuResume: 
    call ResumeGame 
    ret 
     
menuSave: 
    call HandleSaveGame 
    ret 
     
menuLoad: 
    call ShowLoadPlaceholder 
    ret 
     
ShowInGameMenu endp 
 
DrawMenu proc 
    push eax 
    push edx 
     
    call Clrscr 
     
    mov eax, white + (black * 16) 
    call SetTextColor 
     
    mov dl, 31 
    mov dh, 8 
    call Gotoxy 
    mov edx, OFFSET menuTitle 
    call WriteString 
     
    call DrawMenuOption 
     
    mov dl, 30 
    mov dh, 12 
    call Gotoxy 
    call DrawMenuOption1 
     
    mov dl, 30   
    mov dh, 14 
    call Gotoxy 
    call DrawMenuOption2 
     
    mov dl, 20 
    mov dh, 18 
    call Gotoxy 
    mov edx, OFFSET menuInstructions 
    call WriteString 
     
    pop edx 
    pop eax 
    ret 
DrawMenu endp 
 
DrawMenuOption proc 
    mov dl, 30 
    mov dh, 10 
    call Gotoxy 
     
    cmp menuSelection, 0 
    je drawArrow0 
     
    mov edx, OFFSET menuSpaces 
    call WriteString 
    jmp drawText0 
     
drawArrow0: 
    mov edx, OFFSET menuArrow 
    call WriteString 
     
drawText0: 
    mov edx, OFFSET menuOption1 
    call WriteString 
    ret 
DrawMenuOption endp 
 
DrawMenuOption1 proc 
    mov dl, 30 
    mov dh, 12 
    call Gotoxy 
     
    cmp menuSelection, 1 
    je drawArrow1 
     
    mov edx, OFFSET menuSpaces 
    call WriteString 
    jmp drawText1 
     
drawArrow1: 
    mov edx, OFFSET menuArrow 
    call WriteString 
     
drawText1: 
    mov edx, OFFSET menuOption2 
    call WriteString 
    ret 
DrawMenuOption1 endp 
 
DrawMenuOption2 proc 
    mov dl, 30 
    mov dh, 14 
    call Gotoxy 
     
    cmp menuSelection, 2 
    je drawArrow2 
     
    mov edx, OFFSET menuSpaces 
    call WriteString 
    jmp drawText2 
     
drawArrow2: 
    mov edx, OFFSET menuArrow 
    call WriteString 
     
drawText2: 
    mov edx, OFFSET menuOption3 
    call WriteString 
    ret 
DrawMenuOption2 endp 
 
ResumeGame proc 
    call Clrscr 
     
    mov dl, 28 
    mov dh, 12 
    call Gotoxy 
    mov edx, OFFSET menuResuming 
    call WriteString 
     
    mov eax, 2000 
    call Delay 
     
    call ClearGameScreen 
     
    call RedrawGameState 
     
    mov gameMenuActive, 0 
     
    ret 
ResumeGame endp 
 
RedrawGameState proc 
    push eax 
    push ebx 
    push ecx 
     
    call DrawPlayer 
     
    mov ecx, MAX_BULLETS 
    mov ebx, 0 
redrawBulletLoop: 
    cmp bulletActive[ebx], 0 
    je nextBullet 
     
    mov dl, bulletX[ebx] 
    mov dh, bulletY[ebx] 
    mov al, bulletChar 
    call DrawChar 
     
nextBullet: 
    inc ebx 
    loop redrawBulletLoop 
     
    mov ecx, MAX_ENEMIES 
    mov ebx, 0 
redrawEnemyLoop: 
    cmp enemyActive[ebx], 0 
    je nextEnemy 
     
    mov dl, enemyX[ebx] 
    mov dh, enemyY[ebx] 
    mov al, enemyChar 
    call DrawChar 
     
nextEnemy: 
    inc ebx 
    loop redrawEnemyLoop 
     
    mov ecx, MAX_ENEMY_BULLETS 
    mov ebx, 0 
redrawEnemyBulletLoop: 
    cmp enemyBulletActive[ebx], 0 
    je nextEnemyBullet 
     
    mov dl, enemyBulletX[ebx] 
    mov dh, enemyBulletY[ebx] 
    mov al, enemyBulletChar 
    call DrawChar 
     
nextEnemyBullet: 
    inc ebx 
    loop redrawEnemyBulletLoop 
     
    mov ecx, MAX_POWERUPS 
    mov ebx, 0 
redrawPowerupLoop: 
    cmp powerupActive[ebx], 0 
    je nextPowerup 
     
    push ebx 
    call DrawPowerup 
    pop ebx 
     
nextPowerup: 
    inc ebx 
    loop redrawPowerupLoop 
     
    call DisplayGameStats 
     
    pop ecx 
    pop ebx 
    pop eax 
    ret 
RedrawGameState endp 
 
HandleSaveGame proc 
    call SaveGameState 
     
    call ResumeGame 
    ret 
HandleSaveGame endp 
 
ShowLoadPlaceholder proc 
    mov dl, 30 
    mov dh, 20 
    call Gotoxy 
     
    mov eax, yellow + (black * 16) 
    call SetTextColor 
     
    mov edx, OFFSET loadingMsg 
    call WriteString 
     
    mov eax, 500 
    call Delay 
     
    mov dl, 30 
    mov dh, 20 
    call Gotoxy 
    mov ecx, 15 
clearLoadingMsg: 
    mov al, ' ' 
    call WriteChar 
    loop clearLoadingMsg 
     
    mov eax, white + (black * 16) 
    call SetTextColor 
     
    call HandleLoadGame 
     
    ret 
ShowLoadPlaceholder endp 
 
SaveGameState proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
    push esi 
    push edi 
     
    mov edx, OFFSET saveFileName 
    call CreateOutputFile 
    mov fileHandle, eax 
     
    cmp eax, INVALID_HANDLE_VALUE 
    je saveError 
     
    call SavePlayerData 
    call SaveBulletData 
    call SaveEnemyData 
    call SaveEnemyBulletData 
    call SavePowerupData 
    call SaveGameStats 
    call SavePowerupEffects 
     
    mov eax, fileHandle 
    call CloseFile 
     
    call ShowSaveSuccess 
    jmp saveComplete 
     
saveError: 
    call ShowSaveError 
     
saveComplete: 
    pop edi 
    pop esi 
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
SaveGameState endp 
 
SavePlayerData proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET playerX 
    mov ecx, 1 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET playerY 
    mov ecx, 1 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET playerLives 
    mov ecx, 1 
    call WriteToFile 
     
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
SavePlayerData endp 
 
SaveBulletData proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET bulletX 
    mov ecx, MAX_BULLETS 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET bulletY 
    mov ecx, MAX_BULLETS 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET bulletActive 
    mov ecx, MAX_BULLETS 
    call WriteToFile 
     
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
SaveBulletData endp 
 
SaveEnemyData proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyX 
    mov ecx, MAX_ENEMIES 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyY 
    mov ecx, MAX_ENEMIES 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyActive 
    mov ecx, MAX_ENEMIES 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyDirection 
    mov ecx, MAX_ENEMIES 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyMovePattern 
    mov ecx, MAX_ENEMIES 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyRandomTimer 
    mov ecx, MAX_ENEMIES 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyMoveCounter 
    mov ecx, 1 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyMoveDelay 
    mov ecx, 1 
    call WriteToFile 
     
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
SaveEnemyData endp 
 
SaveEnemyBulletData proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyBulletX 
    mov ecx, MAX_ENEMY_BULLETS 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyBulletY 
    mov ecx, MAX_ENEMY_BULLETS 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyBulletActive 
    mov ecx, MAX_ENEMY_BULLETS 
    call WriteToFile 
     
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
SaveEnemyBulletData endp 
 
SavePowerupData proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET powerupX 
    mov ecx, MAX_POWERUPS 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET powerupY 
    mov ecx, MAX_POWERUPS 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET powerupActive 
    mov ecx, MAX_POWERUPS 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET powerupType 
    mov ecx, MAX_POWERUPS 
    call WriteToFile 
     
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
SavePowerupData endp 
 
SaveGameStats proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET playerScore 
    mov ecx, 4 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemiesKilled 
    mov ecx, 1 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET currentLevel 
    mov ecx, 1 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemiesNeeded 
    mov ecx, 1 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET totalEnemiesDestroyed 
    mov ecx, 4 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET highestLevelReached 
    mov ecx, 1 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET gameOver 
    mov ecx, 1 
    call WriteToFile 
     
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
SaveGameStats endp 
 
SavePowerupEffects proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET rapidFireActive 
    mov ecx, 1 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET rapidFireTimer 
    mov ecx, 1 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET multiShotActive 
    mov ecx, 1 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET multiShotTimer 
    mov ecx, 1 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET randomMoveCounter 
    mov ecx, 1 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET randomMoveDelay 
    mov ecx, 1 
    call WriteToFile 
     
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
SavePowerupEffects endp 
 
ShowSaveSuccess proc 
    push eax 
    push edx 
     
    mov dl, 25 
    mov dh, 20 
    call Gotoxy 
     
    mov eax, green + (black * 16) 
    call SetTextColor 
     
    mov edx, OFFSET saveSuccessMsg 
    call WriteString 
     
    mov eax, 2000 
    call Delay 
     
    mov dl, 25 
    mov dh, 20 
    call Gotoxy 
    mov ecx, 25 
clearSuccessMsg: 
    mov al, ' ' 
    call WriteChar 
    loop clearSuccessMsg 
     
    mov eax, white + (black * 16) 
    call SetTextColor 
     
    pop edx 
    pop eax 
    ret 
ShowSaveSuccess endp 
 
ShowSaveError proc 
    push eax 
    push edx 
     
    mov dl, 28 
    mov dh, 20 
    call Gotoxy 
     
    mov eax, red + (black * 16) 
    call SetTextColor 
     
    mov edx, OFFSET saveErrorMsg 
    call WriteString 
     
    mov eax, 2000 
    call Delay 
     
    mov dl, 28 
    mov dh, 20 
    call Gotoxy 
    mov ecx, 20 
clearErrorMsg: 
    mov al, ' ' 
    call WriteChar 
    loop clearErrorMsg 
     
    mov eax, white + (black * 16) 
    call SetTextColor 
     
    pop edx 
    pop eax 
    ret 
ShowSaveError endp 
 
LoadGameState proc 
    push ebx 
    push ecx 
    push edx 
    push esi 
    push edi 
     
    mov edx, OFFSET saveFileName 
    call OpenInputFile 
    mov fileHandle, eax 
     
    cmp eax, INVALID_HANDLE_VALUE 
    je loadError 
     
    call LoadPlayerData 
    jc loadErrorClose 
     
    call LoadBulletData 
    jc loadErrorClose 
     
    call LoadEnemyData 
    jc loadErrorClose 
     
    call LoadEnemyBulletData 
    jc loadErrorClose 
     
    call LoadPowerupData 
    jc loadErrorClose 
     
    call LoadGameStats 
    jc loadErrorClose 
     
    call LoadPowerupEffects 
    jc loadErrorClose 
     
    mov eax, fileHandle 
    call CloseFile 
     
    call ShowLoadSuccess 
    call RestoreGameAfterLoad 
     
    mov al, 1 
    jmp loadComplete 
     
loadErrorClose: 
    mov eax, fileHandle 
    call CloseFile 
     
loadError: 
    call ShowLoadError 
    mov al, 0 
     
loadComplete: 
    pop edi 
    pop esi 
    pop edx 
    pop ecx 
    pop ebx 
    ret 
LoadGameState endp 
 
LoadPlayerData proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET playerX 
    mov ecx, 1 
    call ReadFromFile 
    jc loadPlayerError 
     
    mov eax, fileHandle 
    mov edx, OFFSET playerY 
    mov ecx, 1 
    call ReadFromFile 
    jc loadPlayerError 
     
    mov eax, fileHandle 
    mov edx, OFFSET playerLives 
    mov ecx, 1 
    call ReadFromFile 
    jc loadPlayerError 
     
    clc 
    jmp loadPlayerExit 
     
loadPlayerError: 
    stc 
     
loadPlayerExit: 
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
LoadPlayerData endp 
 
LoadBulletData proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET bulletX 
    mov ecx, MAX_BULLETS 
    call ReadFromFile 
    jc loadBulletError 
     
    mov eax, fileHandle 
    mov edx, OFFSET bulletY 
    mov ecx, MAX_BULLETS 
    call ReadFromFile 
    jc loadBulletError 
     
    mov eax, fileHandle 
    mov edx, OFFSET bulletActive 
    mov ecx, MAX_BULLETS 
    call ReadFromFile 
    jc loadBulletError 
     
    clc 
    jmp loadBulletExit 
     
loadBulletError: 
    stc 
     
loadBulletExit: 
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
LoadBulletData endp 
 
LoadEnemyData proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyX 
    mov ecx, MAX_ENEMIES 
    call ReadFromFile 
    jc loadEnemyError 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyY 
    mov ecx, MAX_ENEMIES 
    call ReadFromFile 
    jc loadEnemyError 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyActive 
    mov ecx, MAX_ENEMIES 
    call ReadFromFile 
    jc loadEnemyError 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyDirection 
    mov ecx, MAX_ENEMIES 
    call ReadFromFile 
    jc loadEnemyError 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyMovePattern 
    mov ecx, MAX_ENEMIES 
    call ReadFromFile 
    jc loadEnemyError 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyRandomTimer 
    mov ecx, MAX_ENEMIES 
    call ReadFromFile 
    jc loadEnemyError 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyMoveCounter 
    mov ecx, 1 
    call ReadFromFile 
    jc loadEnemyError 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyMoveDelay 
    mov ecx, 1 
    call ReadFromFile 
    jc loadEnemyError 
     
    clc 
    jmp loadEnemyExit 
     
loadEnemyError: 
    stc 
     
loadEnemyExit: 
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
LoadEnemyData endp 
 
LoadEnemyBulletData proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyBulletX 
    mov ecx, MAX_ENEMY_BULLETS 
    call ReadFromFile 
    jc loadEnemyBulletError 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyBulletY 
    mov ecx, MAX_ENEMY_BULLETS 
    call ReadFromFile 
    jc loadEnemyBulletError 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyBulletActive 
    mov ecx, MAX_ENEMY_BULLETS 
    call ReadFromFile 
    jc loadEnemyBulletError 
     
    clc 
    jmp loadEnemyBulletExit 
     
loadEnemyBulletError: 
    stc 
     
loadEnemyBulletExit: 
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
LoadEnemyBulletData endp 
 
 
LoadPowerupData proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET powerupX 
    mov ecx, MAX_POWERUPS 
    call ReadFromFile 
    jc loadPowerupError 
     
    mov eax, fileHandle 
    mov edx, OFFSET powerupY 
    mov ecx, MAX_POWERUPS 
    call ReadFromFile 
    jc loadPowerupError 
     
    mov eax, fileHandle 
    mov edx, OFFSET powerupActive 
    mov ecx, MAX_POWERUPS 
    call ReadFromFile 
    jc loadPowerupError 
     
    mov eax, fileHandle 
    mov edx, OFFSET powerupType 
    mov ecx, MAX_POWERUPS 
    call ReadFromFile 
    jc loadPowerupError 
     
    clc 
    jmp loadPowerupExit 
     
loadPowerupError: 
    stc 
     
loadPowerupExit: 
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
LoadPowerupData endp 
 
LoadGameStats proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET playerScore 
    mov ecx, 4 
    call ReadFromFile 
    jc loadStatsError 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemiesKilled 
    mov ecx, 1 
    call ReadFromFile 
    jc loadStatsError 
     
    mov eax, fileHandle 
    mov edx, OFFSET currentLevel 
    mov ecx, 1 
    call ReadFromFile 
    jc loadStatsError 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemiesNeeded 
    mov ecx, 1 
    call ReadFromFile 
    jc loadStatsError 
     
    mov eax, fileHandle 
    mov edx, OFFSET totalEnemiesDestroyed 
    mov ecx, 4 
    call ReadFromFile 
    jc loadStatsError 
     
    mov eax, fileHandle 
    mov edx, OFFSET highestLevelReached 
    mov ecx, 1 
    call ReadFromFile 
    jc loadStatsError 
     
    mov eax, fileHandle 
    mov edx, OFFSET gameOver 
    mov ecx, 1 
    call ReadFromFile 
    jc loadStatsError 
     
    clc 
    jmp loadStatsExit 
     
loadStatsError: 
    stc 
     
loadStatsExit: 
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
LoadGameStats endp 
 
LoadPowerupEffects proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET rapidFireActive 
    mov ecx, 1 
    call ReadFromFile 
    jc loadEffectsError 
     
    mov eax, fileHandle 
    mov edx, OFFSET rapidFireTimer 
    mov ecx, 1 
    call ReadFromFile 
    jc loadEffectsError 
     
    mov eax, fileHandle 
    mov edx, OFFSET multiShotActive 
    mov ecx, 1 
    call ReadFromFile 
    jc loadEffectsError 
     
    mov eax, fileHandle 
    mov edx, OFFSET multiShotTimer 
    mov ecx, 1 
    call ReadFromFile 
    jc loadEffectsError 
     
    mov eax, fileHandle 
    mov edx, OFFSET randomMoveCounter 
    mov ecx, 1 
    call ReadFromFile 
    jc loadEffectsError 
     
    mov eax, fileHandle 
    mov edx, OFFSET randomMoveDelay 
    mov ecx, 1 
    call ReadFromFile 
    jc loadEffectsError 
     
    clc 
    jmp loadEffectsExit 
     
loadEffectsError: 
    stc 
     
loadEffectsExit: 
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
LoadPowerupEffects endp 
 
RestoreGameAfterLoad proc 
    push eax 
    push ebx 
    push ecx 
     
    call ClearGameScreen 
     
    call RedrawGameState 
     
    call SetGameSpeed 
     
    mov gameMenuActive, 0 
     
    pop ecx 
    pop ebx 
    pop eax 
    ret 
RestoreGameAfterLoad endp 
 
ShowLoadSuccess proc 
    push eax 
    push edx 
     
    mov dl, 25 
    mov dh, 20 
    call Gotoxy 
     
    mov eax, green + (black * 16) 
    call SetTextColor 
     
    mov edx, OFFSET loadSuccessMsg 
    call WriteString 
     
    mov eax, 2000 
    call Delay 
     
    mov dl, 25 
    mov dh, 20 
    call Gotoxy 
    mov ecx, 25 
clearLoadSuccessMsg: 
    mov al, ' ' 
    call WriteChar 
    loop clearLoadSuccessMsg 
     
    mov eax, white + (black * 16) 
    call SetTextColor 
     
    pop edx 
    pop eax 
    ret 
ShowLoadSuccess endp 
 
ShowLoadError proc 
    push eax 
    push edx 
     
    mov dl, 25 
    mov dh, 20 
    call Gotoxy 
     
    mov eax, red + (black * 16) 
    call SetTextColor 
     
    mov edx, OFFSET loadErrorMsg 
    call WriteString 
     
    mov eax, 2000 
    call Delay 
     
    mov dl, 25 
    mov dh, 20 
    call Gotoxy 
    mov ecx, 20 
clearLoadErrorMsg: 
    mov al, ' ' 
    call WriteChar 
    loop clearLoadErrorMsg 
     
    mov eax, white + (black * 16) 
    call SetTextColor 
     
    pop edx 
    pop eax 
    ret 
ShowLoadError endp 
 
HandleLoadGame proc 
    push eax 
     
    call LoadGameState 
     
    cmp al, 1 
    je loadSuccessful 
     
    pop eax 
    ret 
     
loadSuccessful: 
    pop eax 
    ret 
HandleLoadGame endp 
 
end main 
include Irvine32.inc 
 
.data 
     
    SCREEN_WIDTH EQU 80                  
    SCREEN_HEIGHT EQU 25 
     
     
    gameTitle BYTE "=== SPACE SHIP BATTLE ===", 0 
    pressKeyMsg BYTE "Press any key to start...", 0 
 
     
    playerX BYTE 40      
    playerY BYTE 22      
    playerChar BYTE '^'  
 
     
    LEFT_ARROW EQU 4Bh       
    RIGHT_ARROW EQU 4Dh      
    SPACEBAR EQU 32          
    ESC_KEY EQU 27           
 
     
    MAX_BULLETS EQU 10       
    bulletX BYTE MAX_BULLETS DUP(0)      
    bulletY BYTE MAX_BULLETS DUP(0)      
    bulletActive BYTE MAX_BULLETS DUP(0)  
    bulletChar BYTE '|'          
 
 
    MAX_ENEMIES EQU 5            
    enemyX BYTE MAX_ENEMIES DUP(0)       
enemyY BYTE MAX_ENEMIES DUP(0)       
enemyActive BYTE MAX_ENEMIES DUP(0)  
enemyChar BYTE 'V'           
enemyMoveCounter BYTE 0          
enemyMoveDelay BYTE 15           
enemyDirection BYTE MAX_ENEMIES DUP(1)   
enemyMovePattern BYTE MAX_ENEMIES DUP(0)  
MOVE_UP EQU 0 
MOVE_DOWN EQU 1 
MOVE_LEFT EQU 2 
MOVE_RIGHT EQU 3 
MOVE_UP_LEFT EQU 4 
MOVE_UP_RIGHT EQU 5 
MOVE_DOWN_LEFT EQU 6 
MOVE_DOWN_RIGHT EQU 7 
MAX_DIRECTIONS EQU 8 
randomMoveCounter BYTE 0 
randomMoveDelay BYTE 8           
enemyRandomTimer BYTE MAX_ENEMIES DUP(0)     
gameOver BYTE 0              
gameOverMsg BYTE "GAME OVER! You were hit by enemy fire!", 0 
playAgainMsg BYTE "Press any key to exit...", 0 
MAX_ENEMY_BULLETS EQU 8 
enemyBulletX BYTE MAX_ENEMY_BULLETS DUP(0) 
enemyBulletY BYTE MAX_ENEMY_BULLETS DUP(0) 
enemyBulletActive BYTE MAX_ENEMY_BULLETS DUP(0) 
enemyBulletChar BYTE '*' 
playerScore DWORD 0 
enemiesKilled BYTE 0 
currentLevel BYTE 1 
enemiesNeeded BYTE 5 
scoreMsg BYTE "Score: ", 0 
levelMsg BYTE "Level: ", 0 
killsMsg BYTE " Kills: ", 0 
needMsg BYTE "/", 0 
playerLives BYTE 3 
livesMsg BYTE " Lives: ", 0 
playerHitMsg BYTE "YOU WERE HIT! Lives remaining: ", 0 
hitDisplayTime BYTE 60 
levelCompleteMsg BYTE "LEVEL COMPLETE! Press any key to continue...", 0 
gameWinMsg BYTE "CONGRATULATIONS! You won all levels!", 0 
winMsg BYTE "Press any key to exit...", 0 
level1DisplayMsg BYTE "LEVEL 1: BEGINNER LEVEL", 0 
level2DisplayMsg BYTE "LEVEL 2: INTERMEDIATE LEVEL", 0 
level3DisplayMsg BYTE "LEVEL 3: ADVANCED LEVEL", 0 
MAX_POWERUPS EQU 3 
POWERUP_SPAWN_CHANCE EQU 8 
POWERUP_RAPID_FIRE EQU 1 
POWERUP_EXTRA_LIFE EQU 2 
POWERUP_MULTI_SHOT EQU 3 
RAPID_FIRE_CHAR EQU 'R' 
EXTRA_LIFE_CHAR EQU 'L' 
MULTI_SHOT_CHAR EQU 'M' 
powerupX BYTE MAX_POWERUPS DUP(0) 
powerupY BYTE MAX_POWERUPS DUP(0) 
powerupActive BYTE MAX_POWERUPS DUP(0) 
powerupType BYTE MAX_POWERUPS DUP(0) 
rapidFireActive BYTE 0 
rapidFireTimer BYTE 0 
RAPID_FIRE_DURATION EQU 150 
multiShotActive BYTE 0 
multiShotTimer BYTE 0 
MULTI_SHOT_DURATION EQU 100 
rapidFireMsg BYTE "RAPID FIRE ACTIVATED!", 0 
extraLifeMsg BYTE "EXTRA LIFE!", 0 
multiShotMsg BYTE "MULTI-SHOT ACTIVATED!", 0 
powerupExpiredMsg BYTE "Power-up expired", 0 
finalScoreMsg BYTE "Final Score: ", 0 
totalKillsMsg BYTE "Total Enemies Destroyed: ", 0 
levelReachedMsg BYTE "Highest Level Reached: ", 0 
playTimeMsg BYTE "Congratulations on your performance!", 0 
thankYouMsg BYTE "Thank you; Menu text messages for playing Space Ship Battle!", 0 
totalEnemiesDestroyed DWORD 0 
gameStartTime DWORD 0 
highestLevelReached BYTE 1 
decorativeLine BYTE "========================================", 0 
starLine BYTE "* * * * * * * * * * * * * * * * * * * *", 0 
gameMenuActive BYTE 0 
menuSelection BYTE 0 
menuTitle BYTE "=== GAME MENU ===", 0 
menuOption1 BYTE "Resume Game", 0 
menuOption2 BYTE "Save Game", 0 
menuOption3 BYTE "Load Game", 0 
menuInstructions BYTE "Use UP/DOWN arrows to navigate, ENTER to select", 0 
menuResuming BYTE "Resuming game in 2 seconds...", 0 
menuArrow BYTE ">>", 0 
menuSpaces BYTE "  ", 0 
tempLoadMsg BYTE "Load feature coming in Prompt 3!", 0 
saveFileName BYTE "spaceship_save.dat", 0 
saveSuccessMsg BYTE "Game saved successfully!", 0 
saveErrorMsg BYTE "Error saving game!", 0 
fileHandle DWORD ? 
GAME_STATE_SIZE EQU 200     
loadSuccessMsg BYTE "Game loaded successfully!", 0 
loadErrorMsg BYTE "Error loading game!", 0 
noSaveFileMsg BYTE "No save file found!", 0 
loadingMsg BYTE "Loading game...", 0 
.code 
main proc 
call RunGame 
exit 
main endp 
InitializeGame proc 
call ClearGameScreen 
call DrawPlayer 
call DisplayGameStats 
ret 
InitializeGame endp 
ClearGameScreen proc 
call Clrscr 
mov dl, 0 
mov dh, 0 
call Gotoxy 
ret 
ClearGameScreen endp 
DrawChar proc 
call Gotoxy 
call WriteChar 
ret 
DrawChar endp 
DrawString proc 
call Gotoxy 
call WriteString 
ret 
DrawString endp 
DrawPlayer proc 
mov dl, playerX 
mov dh, playerY 
mov al, playerChar 
call DrawChar 
ret 
DrawPlayer endp 
 
ErasePlayer proc 
    mov dl, playerX 
    mov dh, playerY 
    mov al, ' ' 
    call DrawChar 
    ret 
ErasePlayer endp 
 
MovePlayerLeft proc 
    cmp playerX, 1 
    jle skipMoveLeft 
         
    call ErasePlayer 
     
    dec playerX 
     
    call DrawPlayer 
     
skipMoveLeft: 
    ret 
MovePlayerLeft endp 
 
 
MovePlayerRight proc 
    cmp playerX, 78 
    jge skipMoveRight 
     
    call ErasePlayer 
     
    inc playerX 
     
    call DrawPlayer 
     
skipMoveRight: 
    ret 
MovePlayerRight endp 
 
 
 
FireBullet proc 
    push eax 
    push ebx 
    push ecx 
     
    call FireSingleBullet 
     
    cmp multiShotActive, 1 
    jne exitShoot 
     
    dec playerX 
    call FireSingleBullet 
    inc playerX 
     
    inc playerX 
    call FireSingleBullet 
    dec playerX 
     
exitShoot: 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
FireBullet endp 
 
FireSingleBullet proc 
    push eax 
    push ebx 
    push ecx 
     
    mov ecx, MAX_BULLETS 
    mov ebx, 0 
     
findBulletSlot: 
    cmp bulletActive[ebx], 0 
    je foundSlot 
    inc ebx 
    loop findBulletSlot 
    jmp exitSingleShoot 
     
foundSlot: 
    mov bulletActive[ebx], 1 
     
    mov al, playerX 
    mov bulletX[ebx], al 
    mov al, playerY 
    dec al 
    mov bulletY[ebx], al 
     
    mov dl, bulletX[ebx] 
    mov dh, bulletY[ebx] 
    mov al, bulletChar 
    call DrawChar 
     
exitSingleShoot: 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
FireSingleBullet endp 
 
MoveBullets proc 
    push eax 
    push ebx 
    push ecx 
     
    mov ecx, MAX_BULLETS 
    mov ebx, 0 
     
moveBulletLoop: 
    cmp bulletActive[ebx], 0 
    je nextBullet 
     
    mov dl, bulletX[ebx] 
    mov dh, bulletY[ebx] 
    mov al, ' ' 
    call DrawChar 
     
    dec bulletY[ebx] 
     
    cmp bulletY[ebx], 0 
    jle deactivateBullet 
     
    mov dl, bulletX[ebx] 
    mov dh, bulletY[ebx] 
    mov al, bulletChar 
    call DrawChar 
     
    jmp nextBullet 
     
deactivateBullet: 
mov bulletActive[ebx], 0 
nextBullet: 
inc ebx 
loop moveBulletLoop 
pop ecx 
pop ebx 
pop eax 
ret 
MoveBullets endp 
EraseBullet proc 
push eax 
push edx 
cmp bulletActive[ebx], 0 
je skipErase 
mov dl, bulletX[ebx] 
mov dh, bulletY[ebx] 
mov al, ' ' 
call DrawChar 
skipErase: 
pop edx 
pop eax 
ret 
EraseBullet endp 
CheckBulletEnemyCollision proc 
push eax 
push ebx 
push ecx 
push edx 
push esi 
mov ecx, MAX_BULLETS 
mov ebx, 0 
bulletLoop: 
cmp bulletActive[ebx], 0 
je nextBullet 
     
    push ecx 
    push ebx 
     
    mov ecx, MAX_ENEMIES 
    mov esi, 0 
     
enemyLoop: 
    cmp enemyActive[esi], 0 
    je nextEnemy 
     
    mov al, bulletX[ebx] 
    cmp al, enemyX[esi] 
    jne nextEnemy 
     
    mov al, bulletY[ebx] 
    cmp al, enemyY[esi] 
    jne nextEnemy 
     
    call DestroyBulletEnemyPair 
    jmp bulletDestroyed 
     
nextEnemy: 
    inc esi 
    loop enemyLoop 
     
bulletDestroyed: 
    pop ebx 
    pop ecx 
    jmp nextBullet 
     
nextBullet: 
    inc ebx 
    loop bulletLoop 
     
    pop esi 
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
CheckBulletEnemyCollision endp 
 
DestroyBulletEnemyPair proc 
    push eax 
    push edx 
     
    mov dl, bulletX[ebx] 
    mov dh, bulletY[ebx] 
    mov al, ' ' 
    call DrawChar 
    mov bulletActive[ebx], 0 
     
    mov dl, enemyX[esi] 
    mov dh, enemyY[esi] 
    mov al, ' ' 
    call DrawChar 
    mov enemyActive[esi], 0 
     
    call UpdateScore 
    pop edx 
    pop eax 
    ret 
DestroyBulletEnemyPair endp 
 
SpawnEnemy proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov ecx, MAX_ENEMIES 
    mov ebx, 0 
     
findEnemySlot: 
    cmp enemyActive[ebx], 0 
    je foundEnemySlot 
     
    inc ebx 
    loop findEnemySlot 
     
    jmp exitSpawn 
     
foundEnemySlot: 
    mov enemyActive[ebx], 1 
     
    call GenerateRandomX 
    mov enemyX[ebx], al 
     
    mov enemyY[ebx], 1 
     
    call InitializeEnemyMovement 
     
    mov dl, enemyX[ebx] 
    mov dh, enemyY[ebx] 
    mov al, enemyChar 
    call DrawChar 
     
exitSpawn: 
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
SpawnEnemy endp 
InitializeEnemyMovement proc 
    push eax 
     
    mov eax, 2 
    call RandomRange 
    cmp eax, 0 
    je setLeftDirection 
     
    mov enemyDirection[ebx], 1 
    jmp setPattern 
     
setLeftDirection: 
    mov enemyDirection[ebx], -1 
     
setPattern: 
    cmp currentLevel, 1 
    je straightPattern 
    cmp currentLevel, 2 
    je sideToSidePattern 
    cmp currentLevel, 3 
    je randomPattern 
     
straightPattern: 
    mov enemyMovePattern[ebx], 0 
    jmp exitInit 
     
sideToSidePattern: 
    mov enemyMovePattern[ebx], 1 
    jmp exitInit 
     
randomPattern: 
    mov enemyMovePattern[ebx], 2 
    mov enemyRandomTimer[ebx], 0 
    jmp exitInit 
     
exitInit: 
    pop eax 
    ret 
InitializeEnemyMovement endp 
 
MoveEnemySideToSide proc 
    push eax 
    push edx 
     
    movsx eax, enemyDirection[ebx] 
    movzx edx, enemyX[ebx] 
     
    add edx, eax 
     
    cmp edx, 1 
    jle reverseToRight 
     
    cmp edx, 78 
    jge reverseToLeft 
     
    mov enemyX[ebx], dl 
    jmp exitSideMove 
     
reverseToRight: 
    mov enemyDirection[ebx], 1 
    mov enemyX[ebx], 2 
    jmp exitSideMove 
     
reverseToLeft: 
    mov enemyDirection[ebx], -1 
    mov enemyX[ebx], 77 
    jmp exitSideMove 
     
exitSideMove: 
    pop edx 
    pop eax 
ret 
MoveEnemySideToSide endp 
MoveEnemyRandomly proc 
push eax 
push edx 
push ecx 
inc enemyRandomTimer[ebx] 
mov al, enemyRandomTimer[ebx] 
cmp al, randomMoveDelay 
jl useCurrentDirection 
mov enemyRandomTimer[ebx], 0 
mov eax, MAX_DIRECTIONS 
call RandomRange 
mov enemyMovePattern[ebx], al 
useCurrentDirection: 
movzx edx, enemyX[ebx] 
movzx ecx, enemyY[ebx] 
movzx eax, enemyMovePattern[ebx] 
cmp eax, MOVE_UP 
je moveUp 
cmp eax, MOVE_DOWN 
je moveDown 
cmp eax, MOVE_LEFT 
je moveLeft 
cmp eax, MOVE_RIGHT 
je moveRight 
cmp eax, MOVE_UP_LEFT 
je moveUpLeft 
cmp eax, MOVE_UP_RIGHT 
je moveUpRight 
cmp eax, MOVE_DOWN_LEFT 
je moveDownLeft 
cmp eax, MOVE_DOWN_RIGHT 
je moveDownRight 
jmp moveDown 
moveUp: 
cmp ecx, 2 
    jle moveDown 
    dec ecx 
    jmp updatePosition 
     
moveDown: 
    inc ecx 
    jmp updatePosition 
     
moveLeft: 
    cmp edx, 2 
    jle moveRight 
    dec edx 
    jmp updatePosition 
     
moveRight: 
    cmp edx, 77 
    jge moveLeft 
    inc edx 
    jmp updatePosition 
     
moveUpLeft: 
    cmp ecx, 2 
    jle moveDownLeft 
    cmp edx, 2 
    jle moveUpRight 
    dec ecx 
    dec edx 
    jmp updatePosition 
     
moveUpRight: 
    cmp ecx, 2 
    jle moveDownRight 
    cmp edx, 77 
    jge moveUpLeft 
    dec ecx 
    inc edx 
    jmp updatePosition 
     
moveDownLeft: 
    cmp edx, 2 
    jle moveDownRight 
    inc ecx 
    dec edx 
    jmp updatePosition 
moveDownRight: 
cmp edx, 77 
jge moveDownLeft 
inc ecx 
inc edx 
jmp updatePosition 
updatePosition: 
mov enemyX[ebx], dl 
mov enemyY[ebx], cl 
pop ecx 
pop edx 
pop eax 
ret 
MoveEnemyRandomly endp 
TrySpawnEnemy proc 
push eax 
cmp currentLevel, 1 
je level1Spawn 
cmp currentLevel, 2 
je level2Spawn 
cmp currentLevel, 3 
je level3Spawn 
jmp noSpawn 
level1Spawn: 
mov eax, 100 
call RandomRange 
cmp eax, 15 
jl spawnNewEnemy 
jmp noSpawn 
level2Spawn: 
mov eax, 100 
call RandomRange 
cmp eax, 40 
jl spawnNewEnemy 
jmp noSpawn 
level3Spawn: 
    mov eax, 100 
    call RandomRange 
    cmp eax, 50 
    jl spawnNewEnemy 
    jmp noSpawn 
     
spawnNewEnemy: 
    call SpawnEnemy 
     
noSpawn: 
    pop eax 
    ret 
TrySpawnEnemy endp 
 
MoveEnemies proc 
    push eax 
    push ebx 
    push ecx 
     
    inc enemyMoveCounter 
     
    mov al, enemyMoveCounter 
    cmp al, enemyMoveDelay 
    jl skipEnemyMovement 
     
    mov enemyMoveCounter, 0 
     
    mov ecx, MAX_ENEMIES 
    mov ebx, 0 
     
moveEnemyLoop: 
    cmp enemyActive[ebx], 0 
    je nextEnemy 
     
    mov dl, enemyX[ebx] 
    mov dh, enemyY[ebx] 
    mov al, ' ' 
    call DrawChar 
     
    cmp enemyMovePattern[ebx], 0 
    je moveStraightDown 
    cmp enemyMovePattern[ebx], 1 
    je moveSideToSideDown 
    cmp enemyMovePattern[ebx], 2 
    je moveRandom 
    jmp moveStraightDown 
     
moveStraightDown: 
    inc enemyY[ebx] 
    jmp checkBoundaries 
     
moveSideToSideDown: 
    call MoveEnemySideToSide 
    inc enemyY[ebx] 
    jmp checkBoundaries 
     
moveRandom: 
    call MoveEnemyRandomly 
    jmp checkBoundaries 
 
checkBoundaries: 
    cmp enemyY[ebx], 25 
    jge deactivateEnemy 
 
    mov dl, enemyX[ebx] 
    mov dh, enemyY[ebx] 
    mov al, enemyChar 
    call DrawChar 
     
    jmp nextEnemy 
     
deactivateEnemy: 
    mov enemyActive[ebx], 0 
     
nextEnemy: 
    inc ebx 
    dec ecx 
    jnz moveEnemyLoop 
     
skipEnemyMovement: 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
MoveEnemies endp 
 
DrawEnemy proc 
    push eax 
push edx 
cmp enemyActive[ebx], 0 
je skipDraw 
mov dl, enemyX[ebx] 
mov dh, enemyY[ebx] 
mov al, enemyChar 
call DrawChar 
skipDraw: 
pop edx 
pop eax 
ret 
DrawEnemy endp 
EraseEnemy proc 
push eax 
push edx 
cmp enemyActive[ebx], 0 
je skipErase 
mov dl, enemyX[ebx] 
mov dh, enemyY[ebx] 
mov al, ' ' 
call DrawChar 
skipErase: 
pop edx 
pop eax 
ret 
EraseEnemy endp 
CheckEnemyReachedBottom proc 
push eax 
push ebx 
push ecx 
mov ecx, MAX_ENEMIES 
mov ebx, 0 
checkEnemyLoop: 
cmp enemyActive[ebx], 0 
    je nextEnemyCheck 
     
    cmp enemyY[ebx], 22 
    jge enemyReachedBottom 
     
nextEnemyCheck: 
    inc ebx 
    loop checkEnemyLoop 
     
    jmp exitCheck 
     
enemyReachedBottom: 
    mov gameOver, 1 
     
exitCheck: 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
CheckEnemyReachedBottom endp 
 
DisplayGameOver proc 
    call Clrscr 
     
    mov eax, red + (black * 16) 
    call SetTextColor 
     
    mov dl, 20 
    mov dh, 10 
    call Gotoxy 
    mov edx, OFFSET gameOverMsg 
    call WriteString 
     
    mov dl, 30 
    mov dh, 12 
    call Gotoxy 
    mov edx, OFFSET playAgainMsg 
    call WriteString 
     
    call ReadKey 
     
    ret 
DisplayGameOver endp 
 
EnemyShoot proc 
push eax 
push ebx 
push ecx 
push esi 
mov ecx, MAX_ENEMIES 
mov ebx, 0 
enemyShootLoop: 
cmp enemyActive[ebx], 0 
je nextEnemyShoot 
cmp currentLevel, 1 
je level1Shoot 
cmp currentLevel, 2 
je level2Shoot 
cmp currentLevel, 3 
je level3Shoot 
jmp nextEnemyShoot 
level1Shoot: 
mov eax, 100 
call RandomRange 
cmp eax, 2 
jl createEnemyBullet 
jmp nextEnemyShoot 
level2Shoot: 
mov eax, 100 
call RandomRange 
cmp eax, 5 
jl createEnemyBullet 
jmp nextEnemyShoot 
level3Shoot: 
mov eax, 100 
call RandomRange 
cmp eax, 8 
jl createEnemyBullet 
jmp nextEnemyShoot 
createEnemyBullet: 
push ebx 
    call FindEnemyBulletSlot 
    cmp esi, -1 
    je noSlotAvailable 
     
    mov enemyBulletActive[esi], 1 
     
    mov al, enemyX[ebx] 
    mov enemyBulletX[esi], al 
     
    mov al, enemyY[ebx] 
    inc al 
    mov enemyBulletY[esi], al 
     
    mov dl, enemyBulletX[esi] 
    mov dh, enemyBulletY[esi] 
    mov al, enemyBulletChar 
    call DrawChar 
     
noSlotAvailable: 
    pop ebx 
     
nextEnemyShoot: 
    inc ebx 
    dec ecx 
    jnz enemyShootLoop 
    pop esi 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
EnemyShoot endp 
 
FindEnemyBulletSlot proc 
    push eax 
    push ecx 
     
    mov ecx, MAX_ENEMY_BULLETS 
    mov esi, 0 
     
findSlotLoop: 
    cmp enemyBulletActive[esi], 0 
    je slotFound 
     
    inc esi 
    loop findSlotLoop 
     
    mov esi, -1 
    jmp exitFind 
     
slotFound: 
     
exitFind: 
    pop ecx 
    pop eax 
    ret 
FindEnemyBulletSlot endp 
 
MoveEnemyBullets proc 
    push eax 
    push ebx 
    push ecx 
     
    mov ecx, MAX_ENEMY_BULLETS 
    mov ebx, 0 
     
moveEnemyBulletLoop: 
    cmp enemyBulletActive[ebx], 0 
    je nextEnemyBullet 
     
    mov dl, enemyBulletX[ebx] 
    mov dh, enemyBulletY[ebx] 
    mov al, ' ' 
    call DrawChar 
     
    inc enemyBulletY[ebx] 
     
    cmp enemyBulletY[ebx], 24 
    jge deactivateEnemyBullet 
     
    mov dl, enemyBulletX[ebx] 
    mov dh, enemyBulletY[ebx] 
    mov al, enemyBulletChar 
    call DrawChar 
     
    jmp nextEnemyBullet 
     
deactivateEnemyBullet: 
    mov enemyBulletActive[ebx], 0 
nextEnemyBullet: 
inc ebx 
loop moveEnemyBulletLoop 
pop ecx 
pop ebx 
pop eax 
ret 
MoveEnemyBullets endp 
CheckEnemyBulletPlayerCollision proc 
push eax 
push ebx 
push ecx 
mov ecx, MAX_ENEMY_BULLETS 
mov ebx, 0 
enemyBulletCollisionLoop: 
cmp enemyBulletActive[ebx], 0 
je nextEnemyBulletCheck 
mov al, enemyBulletX[ebx] 
cmp al, playerX 
jne nextEnemyBulletCheck 
mov al, enemyBulletY[ebx] 
cmp al, playerY 
jne nextEnemyBulletCheck 
call PlayerHitByBullet 
jmp exitCollisionCheck 
nextEnemyBulletCheck: 
inc ebx 
loop enemyBulletCollisionLoop 
exitCollisionCheck: 
pop ecx 
pop ebx 
pop eax 
ret 
CheckEnemyBulletPlayerCollision endp 
 
PlayerHitByBullet proc 
    push eax 
    push edx 
     
    mov dl, enemyBulletX[ebx] 
    mov dh, enemyBulletY[ebx] 
    mov al, ' ' 
    call DrawChar 
    mov enemyBulletActive[ebx], 0 
     
    dec playerLives 
     
    cmp playerLives, 0 
    jle setGameOver 
     
    call ShowPlayerHit 
    call DisplayGameStats 
    jmp continueGame 
     
setGameOver: 
    mov gameOver, 1 
     
continueGame: 
    pop edx 
    pop eax 
    ret 
PlayerHitByBullet endp 
 
ShowPlayerHit proc 
    push eax 
    push edx 
     
    mov eax, red + (black * 16) 
    call SetTextColor 
     
    mov dl, 15 
    mov dh, 15 
    call Gotoxy 
    mov edx, OFFSET playerHitMsg 
    call WriteString 
    movzx eax, playerLives 
    call WriteDec 
     
    mov eax, 1000 
    call Delay 
     
    mov dl, 15 
    mov dh, 15 
    call Gotoxy 
    mov ecx, 40 
clearHitMsg: 
    mov al, ' ' 
    call WriteChar 
    loop clearHitMsg 
     
    mov eax, white + (black * 16) 
    call SetTextColor 
     
    pop edx 
    pop eax 
    ret 
ShowPlayerHit endp 
 
UpdateScore proc 
    push eax 
     
    add playerScore, 10 
     
    inc enemiesKilled 
    inc totalEnemiesDestroyed 
 
    call DisplayGameStats 
     
    pop eax 
    ret 
UpdateScore endp 
 
DisplayGameStats proc 
    push eax 
    push edx 
     
    mov dl, 2 
    mov dh, 0 
    call Gotoxy 
    mov edx, OFFSET scoreMsg 
    call WriteString 
    mov eax, playerScore 
call WriteDec 
mov dl, 20 
mov dh, 0 
call Gotoxy 
mov edx, OFFSET levelMsg 
call WriteString 
movzx eax, currentLevel 
call WriteDec 
mov dl, 35 
mov dh, 0 
call Gotoxy 
mov edx, OFFSET killsMsg 
call WriteString 
movzx eax, enemiesKilled 
call WriteDec 
mov edx, OFFSET needMsg 
call WriteString 
movzx eax, enemiesNeeded 
call WriteDec 
mov dl, 55 
mov dh, 0 
call Gotoxy 
mov edx, OFFSET livesMsg 
call WriteString 
movzx eax, playerLives 
call WriteDec 
pop edx 
pop eax 
ret 
DisplayGameStats endp 
CheckLevelComplete proc 
push eax 
mov al, enemiesKilled 
cmp al, enemiesNeeded 
jl notComplete 
cmp currentLevel, 3 
jge gameComplete 
     
    call AdvanceToNextLevel 
    jmp exitCheck 
     
gameComplete: 
    call DisplayEnhancedGameWin 
    ret 
     
notComplete: 
     
exitCheck: 
    pop eax 
    ret 
CheckLevelComplete endp 
 
AdvanceToNextLevel proc 
    push eax 
     
    call DisplayLevelComplete 
     
    inc currentLevel 
    mov al, currentLevel 
    mov highestLevelReached, al 
     
    mov enemiesKilled, 0 
     
    call DisplayCurrentLevel 
     
    cmp currentLevel, 2 
    je setLevel2 
    cmp currentLevel, 3 
    je setLevel3 
    jmp levelSet 
     
setLevel2: 
    mov enemiesNeeded, 10 
    jmp levelSet 
     
setLevel3: 
    mov enemiesNeeded, 15 
    jmp levelSet 
     
levelSet: 
    call ClearAllEntities 
     
    call DrawPlayer 
    call DisplayGameStats 
     
    pop eax 
    ret 
AdvanceToNextLevel endp 
 
DisplayLevelComplete proc 
    call Clrscr 
     
    mov eax, green + (black * 16) 
    call SetTextColor 
     
    mov dl, 15 
    mov dh, 10 
    call Gotoxy 
    mov edx, OFFSET levelCompleteMsg 
    call WriteString 
     
    call ReadKey 
     
    call ClearGameScreen 
     
    mov eax, white + (black * 16) 
    call SetTextColor 
     
    call DrawPlayer 
     
    ret 
DisplayLevelComplete endp 
 
DisplayGameWin proc 
    call Clrscr 
     
    mov eax, yellow + (black * 16) 
    call SetTextColor 
     
    mov dl, 10 
    mov dh, 10 
    call Gotoxy 
    mov edx, OFFSET gameWinMsg 
    call WriteString 
     
    mov dl, 25 
    mov dh, 12 
    call Gotoxy 
    mov edx, OFFSET winMsg 
    call WriteString 
     
    call ReadKey 
     
    exit 
     
    ret 
DisplayGameWin endp 
 
ClearAllEntities proc 
    push eax 
    push ebx 
    push ecx 
     
    mov ecx, MAX_ENEMIES 
    mov ebx, 0 
     
clearEnemyLoop: 
    mov enemyActive[ebx], 0 
    inc ebx 
    loop clearEnemyLoop 
     
    mov ecx, MAX_BULLETS 
    mov ebx, 0 
     
clearBulletLoop: 
    mov bulletActive[ebx], 0 
    inc ebx 
    loop clearBulletLoop 
     
    mov ecx, MAX_ENEMY_BULLETS 
    mov ebx, 0 
     
clearEnemyBulletLoop: 
    mov enemyBulletActive[ebx], 0 
    inc ebx 
    loop clearEnemyBulletLoop 
    call ResetEnemyMovementData 
    pop ecx 
    pop ebx 
pop eax 
ret 
ClearAllEntities endp 
ResetEnemyMovementData proc 
push eax 
push ebx 
push ecx 
mov ecx, MAX_ENEMIES 
mov ebx, 0 
resetMovementLoop: 
mov enemyDirection[ebx], 1 
mov enemyMovePattern[ebx], 0 
inc ebx 
loop resetMovementLoop 
mov ecx, MAX_ENEMIES 
mov ebx, 0 
resetRandomTimers: 
mov enemyRandomTimer[ebx], 0 
inc ebx 
loop resetRandomTimers 
pop ecx 
pop ebx 
pop eax 
ret 
ResetEnemyMovementData endp 
GenerateRandomX proc 
push ebx 
push ecx 
mov eax, 78 
call RandomRange 
inc eax 
pop ecx 
pop ebx 
ret 
GenerateRandomX endp 
GenerateRandomXInRange proc 
push ebx 
    push ecx 
    push edx 
     
    movzx eax, bh 
    movzx edx, bl 
    sub eax, edx 
    inc eax 
     
    call RandomRange 
    add al, bl 
     
    pop edx 
    pop ecx 
    pop ebx 
    ret 
GenerateRandomXInRange endp 
 
GameDelay proc 
    push eax 
     
    call Delay 
     
    pop eax 
    ret 
GameDelay endp 
 
SetGameSpeed proc 
    push eax 
     
    cmp currentLevel, 1 
    je level1Speed 
    cmp currentLevel, 2 
    je level2Speed 
    cmp currentLevel, 3 
    je level3Speed 
     
level1Speed: 
    mov enemyMoveDelay, 18 
    jmp applyDelay 
     
level2Speed: 
    mov enemyMoveDelay, 22 
    jmp applyDelay 
     
level3Speed: 
    mov enemyMoveDelay, 22 
    mov randomMoveDelay, 6 
    jmp applyDelay 
     
applyDelay: 
    mov eax, 50 
    call GameDelay 
     
    pop eax 
    ret 
SetGameSpeed endp 
 
ResetLevel proc 
    push eax 
    push ebx 
    push ecx 
     
    call ClearAllEntities 
     
    mov playerX, 40 
    mov playerY, 22 
     
    mov gameOver, 0 
     
    call ClearGameScreen 
     
    call DrawPlayer 
     
    call DisplayGameStats 
     
    pop ecx 
    pop ebx 
    pop eax 
    ret 
ResetLevel endp 
 
ResetGame proc 
    push eax 
    push ebx 
    push ecx 
     
    mov playerScore, 0 
    mov enemiesKilled, 0 
    mov currentLevel, 1 
    mov enemiesNeeded, 5 
    mov playerLives, 3 
 
    mov gameOver, 0 
     
    call ResetLevel 
     
    pop ecx 
    pop ebx 
    pop eax 
    ret 
ResetGame endp 
 
InitializeLevel proc 
    push eax 
    push ebx 
    push ecx 
     
    mov currentLevel, al 
     
    call DisplayCurrentLevel 
     
    cmp al, 1 
    je initLevel1 
    cmp al, 2 
    je initLevel2 
    cmp al, 3 
    je initLevel3 
    jmp initComplete 
     
initLevel1: 
    mov enemiesNeeded, 5 
    jmp initComplete 
     
initLevel2: 
    mov enemiesNeeded, 10 
    jmp initComplete 
     
initLevel3: 
    mov enemiesNeeded, 15 
    jmp initComplete 
     
initComplete: 
    mov enemiesKilled, 0 
     
    call ResetLevel 
     
    pop ecx 
    pop ebx 
    pop eax 
    ret 
InitializeLevel endp 
 
RunGame proc 
    call ShowGameIntro 
     
    mov al, 1 
    call InitializeLevel 
     
gameLoop: 
    cmp gameOver, 1 
    je endGame 
     
    cmp gameMenuActive, 1 
    je gameLoop 
     
    call HandleInput 
     
    call MoveBullets 
    call MoveEnemies 
    call MoveEnemyBullets 
    call MovePowerups 
    call UpdatePowerupTimers 
     
    call EnemyShoot 
    call TrySpawnEnemy 
    call TrySpawnPowerup 
     
    call CheckBulletEnemyCollision 
    call CheckEnemyBulletPlayerCollision 
    call CheckEnemyReachedBottom 
    call CheckPowerupCollision 
 
    call CheckLevelComplete 
    call DisplayGameStats 
     
    call SetGameSpeed 
     
    jmp gameLoop 
     
endGame: 
    call DisplayEnhancedGameOver 
    ret 
RunGame endp 
 
ShowGameIntro proc 
    call Clrscr 
     
    mov eax, white + (black * 16) 
    call SetTextColor 
     
    mov dl, 27 
    mov dh, 2 
    call Gotoxy 
    mov edx, OFFSET gameTitle 
    call WriteString 
     
    mov dl, 27 
    mov dh, 12 
    call Gotoxy 
    mov edx, OFFSET pressKeyMsg 
    call WriteString 
     
    call ReadKey 
     
    call ClearGameScreen 
     
    ret 
ShowGameIntro endp 
 
DisplayCurrentLevel proc 
    push eax 
    push edx 
     
    call Clrscr 
     
    mov eax, yellow + (black * 16) 
    call SetTextColor 
     
    cmp currentLevel, 1 
    je showLevel1 
cmp currentLevel, 2 
je showLevel2 
cmp currentLevel, 3 
je showLevel3 
jmp exitDisplay 
showLevel1: 
mov dl, 27 
mov dh, 12 
call Gotoxy 
mov edx, OFFSET level1DisplayMsg 
call WriteString 
jmp showDelay 
showLevel2: 
mov dl, 25 
mov dh, 12 
call Gotoxy 
mov edx, OFFSET level2DisplayMsg 
call WriteString 
jmp showDelay 
showLevel3: 
mov dl, 26 
mov dh, 12 
call Gotoxy 
mov edx, OFFSET level3DisplayMsg 
call WriteString 
jmp showDelay 
showDelay: 
mov eax, 2000 
call Delay 
call ClearGameScreen 
mov eax, white + (black * 16) 
call SetTextColor 
exitDisplay: 
pop edx 
pop eax 
ret 
DisplayCurrentLevel endp 
 
TrySpawnPowerup proc 
    push eax 
    push ebx 
     
    mov eax, 100 
    call RandomRange 
    cmp eax, POWERUP_SPAWN_CHANCE 
    jge noPowerupSpawn 
     
    call FindPowerupSlot 
    cmp ebx, -1 
    je noPowerupSpawn 
     
    mov powerupActive[ebx], 1 
     
    call GenerateRandomX 
    mov powerupX[ebx], al 
    mov powerupY[ebx], 1 
     
    mov eax, 3 
    call RandomRange 
    inc eax 
    mov powerupType[ebx], al 
     
    call DrawPowerup 
     
noPowerupSpawn: 
    pop ebx 
    pop eax 
    ret 
TrySpawnPowerup endp 
 
FindPowerupSlot proc 
    push eax 
    push ecx 
     
    mov ecx, MAX_POWERUPS 
    mov ebx, 0 
     
findSlotLoop: 
    cmp powerupActive[ebx], 0 
    je slotFound 
    inc ebx 
    loop findSlotLoop 
     
    mov ebx, -1 
    jmp exitFind 
     
slotFound: 
     
exitFind: 
    pop ecx 
    pop eax 
    ret 
FindPowerupSlot endp 
 
DrawPowerup proc 
    push eax 
    push edx 
     
    cmp powerupActive[ebx], 0 
    je skipDraw 
     
    mov dl, powerupX[ebx] 
    mov dh, powerupY[ebx] 
    call Gotoxy 
     
    mov al, powerupType[ebx] 
    cmp al, POWERUP_RAPID_FIRE 
    je drawRapidFire 
    cmp al, POWERUP_EXTRA_LIFE 
    je drawExtraLife 
    cmp al, POWERUP_MULTI_SHOT 
    je drawMultiShot 
    jmp skipDraw 
     
drawRapidFire: 
    mov al, RAPID_FIRE_CHAR 
    jmp drawChar1 
     
drawExtraLife: 
    mov al, EXTRA_LIFE_CHAR 
    jmp drawChar1 
     
drawMultiShot: 
    mov al, MULTI_SHOT_CHAR 
    jmp drawChar1 
     
drawChar1: 
    call WriteChar 
     
skipDraw: 
    pop edx 
    pop eax 
    ret 
DrawPowerup endp 
 
MovePowerups proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov ecx, MAX_POWERUPS 
    mov ebx, 0 
     
movePowerupLoop: 
    cmp powerupActive[ebx], 0 
    je nextPowerup 
     
    mov dl, powerupX[ebx] 
    mov dh, powerupY[ebx] 
    call Gotoxy 
    mov al, ' ' 
    call WriteChar 
     
    inc powerupY[ebx] 
     
    cmp powerupY[ebx], 24 
    jge deactivatePowerup 
     
    call DrawPowerup 
    jmp nextPowerup 
     
deactivatePowerup: 
    mov powerupActive[ebx], 0 
     
nextPowerup: 
    inc ebx 
    dec ecx 
    jnz movePowerupLoop 
     
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
MovePowerups endp 
 
CheckPowerupCollision proc 
    push eax 
    push ebx 
    push ecx 
     
    mov ecx, MAX_POWERUPS 
    mov ebx, 0 
     
checkPowerupLoop: 
    cmp powerupActive[ebx], 0 
    je nextPowerupCheck 
     
    mov al, powerupX[ebx] 
    cmp al, playerX 
    jne nextPowerupCheck 
     
    mov al, powerupY[ebx] 
    cmp al, playerY 
    jne nextPowerupCheck 
     
    call CollectPowerup 
    jmp exitCheck 
     
nextPowerupCheck: 
    inc ebx 
    dec ecx 
    jnz checkPowerupLoop 
     
exitCheck: 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
CheckPowerupCollision endp 
 
CollectPowerup proc 
    push eax 
    push edx 
     
    mov dl, powerupX[ebx] 
    mov dh, powerupY[ebx] 
    call Gotoxy 
    mov al, ' ' 
    call WriteChar 
     
    mov al, powerupType[ebx] 
    cmp al, POWERUP_RAPID_FIRE 
    je activateRapidFire 
    cmp al, POWERUP_EXTRA_LIFE 
    je activateExtraLife 
    cmp al, POWERUP_MULTI_SHOT 
    je activateMultiShot 
    jmp deactivatePowerup 
     
activateRapidFire: 
    mov rapidFireActive, 1 
    mov rapidFireTimer, RAPID_FIRE_DURATION 
    call ShowPowerupMessage 
    jmp deactivatePowerup 
     
activateExtraLife: 
    inc playerLives 
    call ShowPowerupMessage 
    jmp deactivatePowerup 
     
activateMultiShot: 
    mov multiShotActive, 1 
    mov multiShotTimer, MULTI_SHOT_DURATION 
    call ShowPowerupMessage 
    jmp deactivatePowerup 
     
deactivatePowerup: 
    mov powerupActive[ebx], 0 
     
    pop edx 
    pop eax 
    ret 
CollectPowerup endp 
 
ShowPowerupMessage proc 
    push eax 
    push edx 
     
    mov dl, 25 
    mov dh, 10 
    call Gotoxy 
     
    cmp al, POWERUP_RAPID_FIRE 
    je showRapidMsg 
    cmp al, POWERUP_EXTRA_LIFE 
    je showLifeMsg 
    cmp al, POWERUP_MULTI_SHOT 
    je showMultiMsg 
    jmp exitShow 
     
showRapidMsg: 
    mov edx, OFFSET rapidFireMsg 
    jmp showMsg 
     
showLifeMsg: 
    mov edx, OFFSET extraLifeMsg 
    jmp showMsg 
     
showMultiMsg: 
    mov edx, OFFSET multiShotMsg 
    jmp showMsg 
     
showMsg: 
    call WriteString 
     
    mov eax, 1000 
    call Delay 
     
    mov dl, 25 
    mov dh, 10 
    call Gotoxy 
    mov ecx, 25 
    clearMsg: 
        mov al, ' ' 
        call WriteChar 
        loop clearMsg 
     
exitShow: 
    pop edx 
pop eax 
ret 
ShowPowerupMessage endp 
UpdatePowerupTimers proc 
push eax 
cmp rapidFireActive, 1 
jne checkMultiShot 
dec rapidFireTimer 
cmp rapidFireTimer, 0 
jg checkMultiShot 
mov rapidFireActive, 0 
checkMultiShot: 
cmp multiShotActive, 1 
jne exitTimers 
dec multiShotTimer 
cmp multiShotTimer, 0 
jg exitTimers 
mov multiShotActive, 0 
exitTimers: 
pop eax 
ret 
UpdatePowerupTimers endp 
DisplayEnhancedGameOver proc 
call Clrscr 
mov eax, red + (black * 16) 
call SetTextColor 
mov dl, 20 
mov dh, 2 
call Gotoxy 
mov edx, OFFSET decorativeLine   
call WriteString 
mov dl, 27 
mov dh, 4 
call Gotoxy 
mov edx, OFFSET gameOverMsg 
call WriteString 
     
    mov dl, 20 
    mov dh, 6 
    call Gotoxy 
    mov edx, OFFSET starLine 
    call WriteString 
     
    mov eax, yellow + (black * 16) 
    call SetTextColor 
     
    mov dl, 25 
    mov dh, 8 
    call Gotoxy 
    mov edx, OFFSET finalScoreMsg 
    call WriteString 
    mov eax, playerScore 
    call WriteDec 
     
    mov dl, 22 
    mov dh, 10 
    call Gotoxy 
    mov edx, OFFSET totalKillsMsg 
    call WriteString 
    mov eax, totalEnemiesDestroyed 
    call WriteDec 
     
    mov dl, 24 
    mov dh, 12 
    call Gotoxy 
    mov edx, OFFSET levelReachedMsg 
    call WriteString 
    movzx eax, highestLevelReached 
    call WriteDec 
     
    mov eax, white + (black * 16) 
    call SetTextColor 
     
    mov dl, 15 
    mov dh, 14 
    call Gotoxy 
    mov edx, OFFSET playTimeMsg 
    call WriteString 
     
    mov dl, 18 
    mov dh, 16 
    call Gotoxy 
    mov edx, OFFSET thankYouMsg 
    call WriteString 
     
    mov dl, 20 
    mov dh, 18 
    call Gotoxy 
    mov edx, OFFSET decorativeLine 
    call WriteString 
     
    mov dl, 30 
    mov dh, 20 
    call Gotoxy 
    mov edx, OFFSET playAgainMsg 
    call WriteString 
     
    call ReadKey 
    ret 
DisplayEnhancedGameOver endp 
 
DisplayEnhancedGameWin proc 
    call Clrscr 
     
    mov eax, green + (black * 16) 
    call SetTextColor 
     
    mov dl, 8 
    mov dh, 4 
    call Gotoxy 
    mov edx, OFFSET gameWinMsg 
    call WriteString 
     
    mov eax, yellow + (black * 16) 
    call SetTextColor 
     
    mov dl, 25 
    mov dh, 8 
    call Gotoxy 
    mov edx, OFFSET finalScoreMsg 
    call WriteString 
    mov eax, playerScore 
    call WriteDec 
     
    mov dl, 22 
    mov dh, 10 
    call Gotoxy 
    mov edx, OFFSET totalKillsMsg 
    call WriteString 
    mov eax, totalEnemiesDestroyed 
    call WriteDec 
     
    mov dl, 18 
    mov dh, 14 
    call Gotoxy 
    mov edx, OFFSET thankYouMsg 
    call WriteString 
     
    mov dl, 25 
    mov dh, 16 
    call Gotoxy 
    mov edx, OFFSET winMsg 
    call WriteString 
     
    call ReadKey 
    ret 
DisplayEnhancedGameWin endp 
 
HandleInput proc 
    mov eax, 0 
    call ReadKey 
    jz noInput 
     
    cmp ah, LEFT_ARROW 
    je moveLeft 
     
    cmp ah, RIGHT_ARROW 
    je moveRight 
     
    cmp al, SPACEBAR 
    je shootBullet 
     
    cmp al, ESC_KEY 
    je showMenu 
     
    jmp noInput 
     
moveLeft: 
    call MovePlayerLeft 
    jmp noInput 
     
moveRight: 
    call MovePlayerRight 
    jmp noInput 
     
shootBullet: 
    call FireBullet 
    jmp noInput 
     
showMenu: 
    call ShowInGameMenu 
    jmp noInput 
 
exitGame: 
    exit 
     
noInput: 
    ret 
HandleInput endp 
 
ShowInGameMenu proc 
    mov gameMenuActive, 1 
    mov menuSelection, 0 
     
    call DrawMenu 
     
menuLoop: 
    call ReadKey 
     
    cmp ah, 48h 
    je menuUp 
     
    cmp ah, 50h 
    je menuDown 
     
    cmp al, 13 
    je menuSelect 
     
    cmp al, 27 
    je menuResume 
     
    jmp menuLoop 
     
menuUp: 
    cmp menuSelection, 0 
    je wrapToBottom 
    dec menuSelection 
    jmp updateMenu 
     
wrapToBottom: 
    mov menuSelection, 2 
    jmp updateMenu 
     
menuDown: 
    cmp menuSelection, 2 
    je wrapToTop 
    inc menuSelection 
    jmp updateMenu 
     
wrapToTop: 
    mov menuSelection, 0 
    jmp updateMenu 
     
updateMenu: 
    call DrawMenu 
    jmp menuLoop 
     
menuSelect: 
    cmp menuSelection, 0 
    je menuResume 
    cmp menuSelection, 1 
    je menuSave 
    cmp menuSelection, 2 
    je menuLoad 
    jmp menuLoop 
     
menuResume: 
    call ResumeGame 
    ret 
     
menuSave: 
    call HandleSaveGame 
    ret 
     
menuLoad: 
    call ShowLoadPlaceholder 
    ret 
     
ShowInGameMenu endp 
 
DrawMenu proc 
    push eax 
    push edx 
     
    call Clrscr 
     
    mov eax, white + (black * 16) 
    call SetTextColor 
     
    mov dl, 31 
    mov dh, 8 
    call Gotoxy 
    mov edx, OFFSET menuTitle 
    call WriteString 
     
    call DrawMenuOption 
     
    mov dl, 30 
    mov dh, 12 
    call Gotoxy 
    call DrawMenuOption1 
     
    mov dl, 30   
    mov dh, 14 
    call Gotoxy 
    call DrawMenuOption2 
     
    mov dl, 20 
    mov dh, 18 
    call Gotoxy 
    mov edx, OFFSET menuInstructions 
    call WriteString 
     
    pop edx 
    pop eax 
    ret 
DrawMenu endp 
 
DrawMenuOption proc 
    mov dl, 30 
    mov dh, 10 
    call Gotoxy 
     
    cmp menuSelection, 0 
    je drawArrow0 
     
    mov edx, OFFSET menuSpaces 
    call WriteString 
    jmp drawText0 
     
drawArrow0: 
    mov edx, OFFSET menuArrow 
    call WriteString 
     
drawText0: 
    mov edx, OFFSET menuOption1 
    call WriteString 
    ret 
DrawMenuOption endp 
 
DrawMenuOption1 proc 
    mov dl, 30 
    mov dh, 12 
    call Gotoxy 
     
    cmp menuSelection, 1 
    je drawArrow1 
     
    mov edx, OFFSET menuSpaces 
    call WriteString 
    jmp drawText1 
     
drawArrow1: 
    mov edx, OFFSET menuArrow 
    call WriteString 
     
drawText1: 
    mov edx, OFFSET menuOption2 
    call WriteString 
    ret 
DrawMenuOption1 endp 
 
DrawMenuOption2 proc 
    mov dl, 30 
    mov dh, 14 
    call Gotoxy 
     
    cmp menuSelection, 2 
    je drawArrow2 
     
    mov edx, OFFSET menuSpaces 
    call WriteString 
    jmp drawText2 
     
drawArrow2: 
    mov edx, OFFSET menuArrow 
    call WriteString 
     
drawText2: 
    mov edx, OFFSET menuOption3 
    call WriteString 
    ret 
DrawMenuOption2 endp 
 
ResumeGame proc 
    call Clrscr 
     
    mov dl, 28 
    mov dh, 12 
    call Gotoxy 
    mov edx, OFFSET menuResuming 
    call WriteString 
     
    mov eax, 2000 
    call Delay 
     
    call ClearGameScreen 
     
    call RedrawGameState 
     
    mov gameMenuActive, 0 
     
    ret 
ResumeGame endp 
 
RedrawGameState proc 
    push eax 
    push ebx 
    push ecx 
     
    call DrawPlayer 
     
    mov ecx, MAX_BULLETS 
    mov ebx, 0 
redrawBulletLoop: 
    cmp bulletActive[ebx], 0 
    je nextBullet 
     
    mov dl, bulletX[ebx] 
    mov dh, bulletY[ebx] 
    mov al, bulletChar 
    call DrawChar 
     
nextBullet: 
    inc ebx 
    loop redrawBulletLoop 
     
    mov ecx, MAX_ENEMIES 
    mov ebx, 0 
redrawEnemyLoop: 
    cmp enemyActive[ebx], 0 
    je nextEnemy 
     
    mov dl, enemyX[ebx] 
    mov dh, enemyY[ebx] 
    mov al, enemyChar 
    call DrawChar 
     
nextEnemy: 
    inc ebx 
    loop redrawEnemyLoop 
     
    mov ecx, MAX_ENEMY_BULLETS 
    mov ebx, 0 
redrawEnemyBulletLoop: 
    cmp enemyBulletActive[ebx], 0 
    je nextEnemyBullet 
     
    mov dl, enemyBulletX[ebx] 
    mov dh, enemyBulletY[ebx] 
    mov al, enemyBulletChar 
    call DrawChar 
     
nextEnemyBullet: 
    inc ebx 
    loop redrawEnemyBulletLoop 
     
    mov ecx, MAX_POWERUPS 
    mov ebx, 0 
redrawPowerupLoop: 
    cmp powerupActive[ebx], 0 
    je nextPowerup 
     
    push ebx 
    call DrawPowerup 
    pop ebx 
     
nextPowerup: 
    inc ebx 
    loop redrawPowerupLoop 
     
    call DisplayGameStats 
     
    pop ecx 
    pop ebx 
    pop eax 
    ret 
RedrawGameState endp 
 
HandleSaveGame proc 
    call SaveGameState 
     
    call ResumeGame 
    ret 
HandleSaveGame endp 
 
ShowLoadPlaceholder proc 
    mov dl, 30 
    mov dh, 20 
    call Gotoxy 
     
    mov eax, yellow + (black * 16) 
    call SetTextColor 
     
    mov edx, OFFSET loadingMsg 
    call WriteString 
     
    mov eax, 500 
    call Delay 
     
    mov dl, 30 
    mov dh, 20 
    call Gotoxy 
    mov ecx, 15 
clearLoadingMsg: 
    mov al, ' ' 
    call WriteChar 
    loop clearLoadingMsg 
     
    mov eax, white + (black * 16) 
    call SetTextColor 
     
    call HandleLoadGame 
     
    ret 
ShowLoadPlaceholder endp 
 
SaveGameState proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
    push esi 
    push edi 
     
    mov edx, OFFSET saveFileName 
    call CreateOutputFile 
    mov fileHandle, eax 
     
    cmp eax, INVALID_HANDLE_VALUE 
    je saveError 
     
    call SavePlayerData 
    call SaveBulletData 
    call SaveEnemyData 
    call SaveEnemyBulletData 
    call SavePowerupData 
    call SaveGameStats 
    call SavePowerupEffects 
     
    mov eax, fileHandle 
    call CloseFile 
     
    call ShowSaveSuccess 
    jmp saveComplete 
     
saveError: 
    call ShowSaveError 
     
saveComplete: 
    pop edi 
    pop esi 
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
SaveGameState endp 
 
SavePlayerData proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET playerX 
    mov ecx, 1 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET playerY 
    mov ecx, 1 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET playerLives 
    mov ecx, 1 
    call WriteToFile 
     
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
SavePlayerData endp 
 
SaveBulletData proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET bulletX 
    mov ecx, MAX_BULLETS 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET bulletY 
    mov ecx, MAX_BULLETS 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET bulletActive 
    mov ecx, MAX_BULLETS 
    call WriteToFile 
     
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
SaveBulletData endp 
 
SaveEnemyData proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyX 
    mov ecx, MAX_ENEMIES 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyY 
    mov ecx, MAX_ENEMIES 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyActive 
    mov ecx, MAX_ENEMIES 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyDirection 
    mov ecx, MAX_ENEMIES 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyMovePattern 
    mov ecx, MAX_ENEMIES 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyRandomTimer 
    mov ecx, MAX_ENEMIES 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyMoveCounter 
    mov ecx, 1 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyMoveDelay 
    mov ecx, 1 
    call WriteToFile 
     
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
SaveEnemyData endp 
 
SaveEnemyBulletData proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyBulletX 
    mov ecx, MAX_ENEMY_BULLETS 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyBulletY 
    mov ecx, MAX_ENEMY_BULLETS 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyBulletActive 
    mov ecx, MAX_ENEMY_BULLETS 
    call WriteToFile 
     
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
SaveEnemyBulletData endp 
 
SavePowerupData proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET powerupX 
    mov ecx, MAX_POWERUPS 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET powerupY 
    mov ecx, MAX_POWERUPS 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET powerupActive 
    mov ecx, MAX_POWERUPS 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET powerupType 
    mov ecx, MAX_POWERUPS 
    call WriteToFile 
     
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
SavePowerupData endp 
 
SaveGameStats proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET playerScore 
    mov ecx, 4 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemiesKilled 
    mov ecx, 1 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET currentLevel 
    mov ecx, 1 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemiesNeeded 
    mov ecx, 1 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET totalEnemiesDestroyed 
    mov ecx, 4 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET highestLevelReached 
    mov ecx, 1 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET gameOver 
    mov ecx, 1 
    call WriteToFile 
     
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
SaveGameStats endp 
 
SavePowerupEffects proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET rapidFireActive 
    mov ecx, 1 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET rapidFireTimer 
    mov ecx, 1 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET multiShotActive 
    mov ecx, 1 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET multiShotTimer 
    mov ecx, 1 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET randomMoveCounter 
    mov ecx, 1 
    call WriteToFile 
     
    mov eax, fileHandle 
    mov edx, OFFSET randomMoveDelay 
    mov ecx, 1 
    call WriteToFile 
     
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
SavePowerupEffects endp 
 
ShowSaveSuccess proc 
    push eax 
    push edx 
     
    mov dl, 25 
    mov dh, 20 
    call Gotoxy 
     
    mov eax, green + (black * 16) 
    call SetTextColor 
     
    mov edx, OFFSET saveSuccessMsg 
    call WriteString 
     
    mov eax, 2000 
    call Delay 
     
    mov dl, 25 
    mov dh, 20 
    call Gotoxy 
    mov ecx, 25 
clearSuccessMsg: 
    mov al, ' ' 
    call WriteChar 
    loop clearSuccessMsg 
     
    mov eax, white + (black * 16) 
    call SetTextColor 
pop edx 
pop eax 
ret 
ShowSaveSuccess endp 
ShowSaveError proc 
push eax 
push edx 
mov dl, 28 
mov dh, 20 
call Gotoxy 
mov eax, red + (black * 16) 
call SetTextColor 
mov edx, OFFSET saveErrorMsg 
call WriteString 
mov eax, 2000 
call Delay 
mov dl, 28 
mov dh, 20 
call Gotoxy 
mov ecx, 20 
clearErrorMsg: 
mov al, ' ' 
call WriteChar 
loop clearErrorMsg 
mov eax, white + (black * 16) 
call SetTextColor 
pop edx 
pop eax 
ret 
ShowSaveError endp 
LoadGameState proc 
push ebx 
push ecx 
push edx 
    push esi 
    push edi 
     
    mov edx, OFFSET saveFileName 
    call OpenInputFile 
    mov fileHandle, eax 
     
    cmp eax, INVALID_HANDLE_VALUE 
    je loadError 
     
    call LoadPlayerData 
    jc loadErrorClose 
     
    call LoadBulletData 
    jc loadErrorClose 
     
    call LoadEnemyData 
    jc loadErrorClose 
     
    call LoadEnemyBulletData 
    jc loadErrorClose 
     
    call LoadPowerupData 
    jc loadErrorClose 
     
    call LoadGameStats 
    jc loadErrorClose 
     
    call LoadPowerupEffects 
    jc loadErrorClose 
     
    mov eax, fileHandle 
    call CloseFile 
     
    call ShowLoadSuccess 
    call RestoreGameAfterLoad 
     
    mov al, 1 
    jmp loadComplete 
     
loadErrorClose: 
    mov eax, fileHandle 
    call CloseFile 
     
loadError: 
    call ShowLoadError 
    mov al, 0 
     
loadComplete: 
    pop edi 
    pop esi 
    pop edx 
    pop ecx 
    pop ebx 
    ret 
LoadGameState endp 
 
LoadPlayerData proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET playerX 
    mov ecx, 1 
    call ReadFromFile 
    jc loadPlayerError 
     
    mov eax, fileHandle 
    mov edx, OFFSET playerY 
    mov ecx, 1 
    call ReadFromFile 
    jc loadPlayerError 
     
    mov eax, fileHandle 
    mov edx, OFFSET playerLives 
    mov ecx, 1 
    call ReadFromFile 
    jc loadPlayerError 
     
    clc 
    jmp loadPlayerExit 
     
loadPlayerError: 
    stc 
     
loadPlayerExit: 
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
LoadPlayerData endp 
 
LoadBulletData proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET bulletX 
    mov ecx, MAX_BULLETS 
    call ReadFromFile 
    jc loadBulletError 
     
    mov eax, fileHandle 
    mov edx, OFFSET bulletY 
    mov ecx, MAX_BULLETS 
    call ReadFromFile 
    jc loadBulletError 
     
    mov eax, fileHandle 
    mov edx, OFFSET bulletActive 
    mov ecx, MAX_BULLETS 
    call ReadFromFile 
    jc loadBulletError 
     
    clc 
    jmp loadBulletExit 
     
loadBulletError: 
    stc 
     
loadBulletExit: 
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
LoadBulletData endp 
 
LoadEnemyData proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyX 
    mov ecx, MAX_ENEMIES 
    call ReadFromFile 
    jc loadEnemyError 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyY 
    mov ecx, MAX_ENEMIES 
    call ReadFromFile 
    jc loadEnemyError 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyActive 
    mov ecx, MAX_ENEMIES 
    call ReadFromFile 
    jc loadEnemyError 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyDirection 
    mov ecx, MAX_ENEMIES 
    call ReadFromFile 
    jc loadEnemyError 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyMovePattern 
    mov ecx, MAX_ENEMIES 
    call ReadFromFile 
    jc loadEnemyError 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyRandomTimer 
    mov ecx, MAX_ENEMIES 
    call ReadFromFile 
    jc loadEnemyError 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyMoveCounter 
    mov ecx, 1 
    call ReadFromFile 
    jc loadEnemyError 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyMoveDelay 
    mov ecx, 1 
    call ReadFromFile 
    jc loadEnemyError 
     
    clc 
    jmp loadEnemyExit 
     
loadEnemyError: 
    stc 
     
loadEnemyExit: 
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
LoadEnemyData endp 
 
LoadEnemyBulletData proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyBulletX 
    mov ecx, MAX_ENEMY_BULLETS 
    call ReadFromFile 
    jc loadEnemyBulletError 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyBulletY 
    mov ecx, MAX_ENEMY_BULLETS 
    call ReadFromFile 
    jc loadEnemyBulletError 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemyBulletActive 
    mov ecx, MAX_ENEMY_BULLETS 
    call ReadFromFile 
    jc loadEnemyBulletError 
     
    clc 
    jmp loadEnemyBulletExit 
     
loadEnemyBulletError: 
    stc 
     
loadEnemyBulletExit: 
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
LoadEnemyBulletData endp 
 
 
LoadPowerupData proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET powerupX 
    mov ecx, MAX_POWERUPS 
    call ReadFromFile 
    jc loadPowerupError 
     
    mov eax, fileHandle 
    mov edx, OFFSET powerupY 
    mov ecx, MAX_POWERUPS 
    call ReadFromFile 
    jc loadPowerupError 
     
    mov eax, fileHandle 
    mov edx, OFFSET powerupActive 
    mov ecx, MAX_POWERUPS 
    call ReadFromFile 
    jc loadPowerupError 
     
    mov eax, fileHandle 
    mov edx, OFFSET powerupType 
    mov ecx, MAX_POWERUPS 
    call ReadFromFile 
    jc loadPowerupError 
     
    clc 
    jmp loadPowerupExit 
     
loadPowerupError: 
    stc 
     
loadPowerupExit: 
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
LoadPowerupData endp 
 
LoadGameStats proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET playerScore 
    mov ecx, 4 
    call ReadFromFile 
    jc loadStatsError 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemiesKilled 
    mov ecx, 1 
    call ReadFromFile 
    jc loadStatsError 
     
    mov eax, fileHandle 
    mov edx, OFFSET currentLevel 
    mov ecx, 1 
    call ReadFromFile 
    jc loadStatsError 
     
    mov eax, fileHandle 
    mov edx, OFFSET enemiesNeeded 
    mov ecx, 1 
    call ReadFromFile 
    jc loadStatsError 
     
    mov eax, fileHandle 
    mov edx, OFFSET totalEnemiesDestroyed 
    mov ecx, 4 
    call ReadFromFile 
    jc loadStatsError 
     
    mov eax, fileHandle 
    mov edx, OFFSET highestLevelReached 
    mov ecx, 1 
    call ReadFromFile 
    jc loadStatsError 
     
    mov eax, fileHandle 
    mov edx, OFFSET gameOver 
    mov ecx, 1 
    call ReadFromFile 
    jc loadStatsError 
     
    clc 
    jmp loadStatsExit 
     
loadStatsError: 
    stc 
     
loadStatsExit: 
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
LoadGameStats endp 
 
LoadPowerupEffects proc 
    push eax 
    push ebx 
    push ecx 
    push edx 
     
    mov eax, fileHandle 
    mov edx, OFFSET rapidFireActive 
    mov ecx, 1 
    call ReadFromFile 
    jc loadEffectsError 
     
    mov eax, fileHandle 
    mov edx, OFFSET rapidFireTimer 
    mov ecx, 1 
    call ReadFromFile 
    jc loadEffectsError 
     
    mov eax, fileHandle 
    mov edx, OFFSET multiShotActive 
    mov ecx, 1 
    call ReadFromFile 
    jc loadEffectsError 
     
    mov eax, fileHandle 
    mov edx, OFFSET multiShotTimer 
    mov ecx, 1 
    call ReadFromFile 
    jc loadEffectsError 
     
    mov eax, fileHandle 
    mov edx, OFFSET randomMoveCounter 
    mov ecx, 1 
    call ReadFromFile 
    jc loadEffectsError 
     
    mov eax, fileHandle 
    mov edx, OFFSET randomMoveDelay 
    mov ecx, 1 
    call ReadFromFile 
    jc loadEffectsError 
     
    clc 
    jmp loadEffectsExit 
     
loadEffectsError: 
    stc 
     
loadEffectsExit: 
    pop edx 
    pop ecx 
    pop ebx 
    pop eax 
    ret 
LoadPowerupEffects endp 
 
RestoreGameAfterLoad proc 
    push eax 
    push ebx 
    push ecx 
     
    call ClearGameScreen 
     
    call RedrawGameState 
     
    call SetGameSpeed 
     
    mov gameMenuActive, 0 
     
    pop ecx 
    pop ebx 
    pop eax 
    ret 
RestoreGameAfterLoad endp 
 
ShowLoadSuccess proc 
    push eax 
    push edx 
     
    mov dl, 25 
    mov dh, 20 
    call Gotoxy 
     
    mov eax, green + (black * 16) 
    call SetTextColor 
     
    mov edx, OFFSET loadSuccessMsg 
    call WriteString 
     
    mov eax, 2000 
    call Delay 
     
    mov dl, 25 
    mov dh, 20 
    call Gotoxy 
    mov ecx, 25 
clearLoadSuccessMsg: 
    mov al, ' ' 
    call WriteChar 
    loop clearLoadSuccessMsg 
     
    mov eax, white + (black * 16) 
    call SetTextColor 
     
    pop edx 
    pop eax 
    ret 
ShowLoadSuccess endp 
 
ShowLoadError proc 
    push eax 
    push edx 
     
    mov dl, 25 
    mov dh, 20 
    call Gotoxy 
     
    mov eax, red + (black * 16) 
    call SetTextColor 
     
    mov edx, OFFSET loadErrorMsg 
    call WriteString 
     
    mov eax, 2000 
    call Delay 
     
    mov dl, 25 
    mov dh, 20 
    call Gotoxy 
    mov ecx, 20 
clearLoadErrorMsg: 
    mov al, ' ' 
    call WriteChar 
    loop clearLoadErrorMsg 
     
    mov eax, white + (black * 16) 
    call SetTextColor 
     
pop edx 
pop eax 
ret 
ShowLoadError endp 
HandleLoadGame proc 
push eax 
call LoadGameState 
cmp al, 1 
je loadSuccessful 
pop eax 
ret 
loadSuccessful: 
pop eax 
ret 
HandleLoadGame endp 
end main
