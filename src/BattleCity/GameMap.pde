// Bradley Nieto（for variable identify and map1） Lucas Li（for map2-9）
class GameMap {
  
  // member variable
  int tileType;
  final int TILE_EMPTY = 0;  final int TILE_BRICK = 1;
  final int TILE_STEEL = 2;  final int TILE_EAGLE = 3;
  final int TILE_BUSH = 4;   final int TILE_WATER = 5;
  final int TILE_LAVA = 6;
  
  int[][] grid;
  int cellSize = TILE_SIZE;
  // constructor
  GameMap() {grid = new int[GRID_ROWS][GRID_COLS];}
  
  void setTile(int col, int row, int tileType) {
    // checks only in the boundaries of the map
    if (col >= 0 && col < GRID_COLS && row >=0 && row < GRID_ROWS) {
      grid[row][col] = tileType;
    }
  }
  void display() {
    for (int r = 0; r < grid.length; r++) {for (int c = 0; c < grid[r].length; c++) {
      //noStroke();
      if (grid[r][c] == 0) {fill(200); rect(c * cellSize, r * cellSize, cellSize, cellSize);}     /* empty tile */ if (grid[r][c] == 1) {image(brickImg, c * cellSize, r * cellSize, cellSize, cellSize);}  /* brick tile */
      if (grid[r][c] == 2) {image(metalImg, c * cellSize, r * cellSize, cellSize, cellSize);}   /* steel tile */ if (grid[r][c] == 3) {image(eagleImg, c * cellSize, r * cellSize, cellSize, cellSize);}  /* eagle tile */
      if (grid[r][c] == 4) {image(grassImg, c * cellSize, r * cellSize, cellSize, cellSize);}   /* tile bush  */ if (grid[r][c] == 5) {image(waterImg, c * cellSize, r * cellSize, cellSize, cellSize);}  /* tile water */
      if (grid[r][c] == 6) {fill(239, 55, 45);rect(c*cellSize, r*cellSize, cellSize, cellSize);}/* lava tile  */                                                                                        }}
}
  
  int getTile(int x, int y) {
    if (x < 0 || x >= GRID_COLS || y < 0 || y >= GRID_ROWS) {tileType = TILE_STEEL; return tileType;}
    else if (grid[y][x] == 1) {/*println("brick tile at ", x, "," ,y);*/tileType = TILE_BRICK; return tileType;} 
    else if (grid[y][x] == 2) {/*println("steel tile at", x, ",", y);*/ tileType = TILE_STEEL; return tileType;}
    else if (grid[y][x] == 3) {/*println("eagle tile at", x, ",", y);*/ tileType = TILE_EAGLE; return tileType;}
    else if (grid[y][x] == 4) {/*println(" bush tile at", x, "," ,y);*/ tileType = TILE_BUSH; return tileType;}
    else if (grid[y][x] == 5) {/*println("water tile at", x, "," ,y);*/ tileType = TILE_WATER; return tileType;}
    else if (grid[y][x] == 6) {tileType = TILE_LAVA; return tileType;}
    else {tileType = TILE_EMPTY; return tileType;}
              
   }
                            

  void maps() {
switch (currentLevel) {
  case 1:
      // eagle
      setTile(6, 12, 3);
      
      // eagle defense
      setTile(5, 12, TILE_BRICK);
      setTile(7, 12, TILE_BRICK);
      setTile(6, 11, TILE_BRICK);
      
      // obscurities
      setTile(6, 6, TILE_STEEL);
      setTile(3, 6, TILE_WATER);
      setTile(9, 6, TILE_WATER);
      setTile(6, 9, TILE_LAVA);
      
      // map
      setTile(1, 1, TILE_BRICK);
      setTile(2, 1, TILE_BRICK);
      setTile(4, 1, TILE_BRICK);
      setTile(5, 1, TILE_BRICK);
      setTile(7, 1, TILE_BRICK);
      setTile(8, 1, TILE_BRICK);
      setTile(10, 1, TILE_BRICK);
      setTile(11, 1, TILE_BRICK);
      setTile(13, 1, TILE_BRICK);
     
      setTile(1, 3, TILE_BRICK);
      setTile(2, 3, TILE_BRICK);
      setTile(4, 3, TILE_BRICK);
      setTile(5, 3, TILE_BRICK);
      setTile(7, 3, TILE_BRICK);
      setTile(8, 3, TILE_BRICK);
      setTile(10, 3, TILE_BRICK);
      setTile(11, 3, TILE_BRICK);
      setTile(13, 3, TILE_BRICK);
      
      setTile(1, 5, TILE_BRICK);
      setTile(2, 5, TILE_BRICK);
      setTile(4, 5, TILE_BRICK);
      setTile(5, 5, TILE_BRICK);
      setTile(7, 5, TILE_BRICK);
      setTile(8, 5, TILE_BRICK);
      setTile(10, 5, TILE_BRICK);
      setTile(11, 5, TILE_BRICK);
      setTile(13, 5, TILE_BRICK);
      
      setTile(1, 7, TILE_BRICK);
      setTile(2, 7, TILE_BRICK);
      setTile(4, 7, TILE_BRICK);
      setTile(5, 7, TILE_BRICK);
      setTile(7, 7, TILE_BRICK);
      setTile(8, 7, TILE_BRICK);
      setTile(10, 7, TILE_BRICK);
      setTile(11, 7, TILE_BRICK);
      setTile(13, 7, TILE_BRICK);
      
      setTile(1, 9, TILE_BRICK);
      setTile(2, 9, TILE_BUSH);
      setTile(3, 9, TILE_BUSH);
      setTile(4, 9, TILE_BRICK);
      setTile(5, 9, TILE_BRICK);
      setTile(7, 9, TILE_BRICK);
      setTile(8, 9, TILE_BRICK);
      setTile(10, 9, TILE_BRICK);
      setTile(11, 9, TILE_BRICK);  
      setTile(13, 9, TILE_BRICK);
     
      setTile(1, 11, TILE_BRICK);
      setTile(2, 11, TILE_BRICK);
      setTile(5, 11, TILE_BRICK);
      setTile(7, 11, TILE_BRICK);
      setTile(10, 11, TILE_BRICK);
      setTile(11, 11, TILE_BRICK);  
      setTile(13, 11, TILE_BRICK);
            break;

      case 2:
      setTile(6, 12, TILE_EAGLE);
      setTile(5, 12, TILE_BRICK);
      setTile(7, 12, TILE_BRICK);
      setTile(6, 11, TILE_BRICK);

      setTile(2, 2, TILE_BRICK);
      setTile(3, 2, TILE_BRICK);
      setTile(5, 2, TILE_STEEL);
      setTile(7, 2, TILE_STEEL);
      setTile(9, 2, TILE_BRICK);
      setTile(10, 2, TILE_BRICK);

      setTile(2, 5, TILE_BRICK);
      setTile(3, 5, TILE_BRICK);
      setTile(5, 5, TILE_BUSH);
      setTile(6, 5, TILE_BUSH);
      setTile(7, 5, TILE_BUSH);
      setTile(9, 5, TILE_BRICK);
      setTile(10, 5, TILE_BRICK);

      setTile(2, 7, TILE_BRICK);
      setTile(10, 7, TILE_BRICK);
      setTile(4, 8, TILE_STEEL);
      setTile(8, 8, TILE_STEEL);
      break;

      case 3:
      setTile(6, 12, TILE_EAGLE);
      setTile(5, 12, TILE_BRICK);
      setTile(7, 12, TILE_BRICK);
      setTile(6, 11, TILE_BRICK);

      setTile(3, 2, TILE_BRICK);
      setTile(3, 3, TILE_BRICK);
      setTile(3, 4, TILE_BRICK);
      setTile(3, 5, TILE_BRICK);
      setTile(3, 6, TILE_BRICK);

      setTile(9, 2, TILE_BRICK);
      setTile(9, 3, TILE_BRICK);
      setTile(9, 4, TILE_BRICK);
      setTile(9, 5, TILE_BRICK);
      setTile(9, 6, TILE_BRICK);

      setTile(3, 8, TILE_BRICK);
      setTile(3, 9, TILE_STEEL);
      setTile(9, 8, TILE_BRICK);
      setTile(9, 9, TILE_STEEL);

      setTile(6, 3, TILE_BUSH);
      setTile(6, 4, TILE_BUSH);
      setTile(6, 6, TILE_STEEL);
      setTile(6, 8, TILE_BUSH);
      break;

      case 4:
      setTile(6, 12, TILE_EAGLE);
      setTile(5, 12, TILE_BRICK);
      setTile(7, 12, TILE_BRICK);
      setTile(6, 11, TILE_BRICK);

      setTile(2, 2, TILE_BUSH);
      setTile(3, 2, TILE_BUSH);
      setTile(4, 2, TILE_BUSH);
      setTile(2, 3, TILE_BUSH);
      setTile(3, 3, TILE_BUSH);
      setTile(4, 3, TILE_BUSH);

      setTile(8, 2, TILE_BUSH);
      setTile(9, 2, TILE_BUSH);
      setTile(10, 2, TILE_BUSH);
      setTile(8, 3, TILE_BUSH);
      setTile(9, 3, TILE_BUSH);
      setTile(10, 3, TILE_BUSH);

      setTile(2, 8, TILE_BUSH);
      setTile(3, 8, TILE_BUSH);
      setTile(4, 8, TILE_BUSH);
      setTile(8, 8, TILE_BUSH);
      setTile(9, 8, TILE_BUSH);
      setTile(10, 8, TILE_BUSH);

      setTile(5, 4, TILE_BRICK);
      setTile(6, 4, TILE_STEEL);
      setTile(7, 4, TILE_BRICK);
      setTile(5, 6, TILE_BRICK);
      setTile(7, 6, TILE_BRICK);
      setTile(5, 8, TILE_BRICK);
      setTile(6, 8, TILE_STEEL);
      setTile(7, 8, TILE_BRICK);
      break;

      case 5:
      setTile(6, 12, TILE_EAGLE);
      setTile(5, 12, TILE_BRICK);
      setTile(7, 12, TILE_BRICK);
      setTile(6, 11, TILE_BRICK);

      setTile(2, 2, TILE_BRICK);
      setTile(3, 2, TILE_BRICK);
      setTile(4, 2, TILE_BRICK);
      setTile(8, 2, TILE_BRICK);
      setTile(9, 2, TILE_BRICK);
      setTile(10, 2, TILE_BRICK);

      setTile(2, 5, TILE_BRICK);
      setTile(3, 5, TILE_BRICK);
      setTile(4, 5, TILE_BRICK);
      setTile(8, 5, TILE_BRICK);
      setTile(9, 5, TILE_BRICK);
      setTile(10, 5, TILE_BRICK);

      setTile(4, 3, TILE_STEEL);
      setTile(8, 3, TILE_STEEL);
      setTile(2, 6, TILE_STEEL);
      setTile(10, 6, TILE_STEEL);

      setTile(4, 8, TILE_BRICK);
      setTile(5, 8, TILE_BRICK);
      setTile(7, 8, TILE_BRICK);
      setTile(8, 8, TILE_BRICK);
      setTile(6, 6, TILE_LAVA);
      break;

      case 6:
      setTile(6, 12, TILE_EAGLE);
      setTile(5, 12, TILE_BRICK);
      setTile(7, 12, TILE_BRICK);
      setTile(6, 11, TILE_BRICK);

      setTile(2, 3, TILE_STEEL);
      setTile(4, 3, TILE_STEEL);
      setTile(6, 3, TILE_STEEL);
      setTile(8, 3, TILE_STEEL);
      setTile(10, 3, TILE_STEEL);

      setTile(2, 7, TILE_STEEL);
      setTile(4, 7, TILE_STEEL);
      setTile(6, 7, TILE_STEEL);
      setTile(8, 7, TILE_STEEL);
      setTile(10, 7, TILE_STEEL);

      setTile(3, 5, TILE_BRICK);
      setTile(5, 5, TILE_BRICK);
      setTile(7, 5, TILE_BRICK);
      setTile(9, 5, TILE_BRICK);

      setTile(3, 9, TILE_BUSH);
      setTile(5, 9, TILE_BRICK);
      setTile(7, 9, TILE_BRICK);
      setTile(9, 9, TILE_BUSH);
      break;

      case 7:
      setTile(6, 12, TILE_EAGLE);
      setTile(5, 12, TILE_BRICK);
      setTile(7, 12, TILE_BRICK);
      setTile(6, 11, TILE_BRICK);

      setTile(2, 2, TILE_BRICK);
      setTile(2, 3, TILE_BRICK);
      setTile(2, 4, TILE_BRICK);
      setTile(3, 4, TILE_BRICK);
      setTile(4, 4, TILE_STEEL);

      setTile(10, 2, TILE_BRICK);
      setTile(10, 3, TILE_BRICK);
      setTile(10, 4, TILE_BRICK);
      setTile(9, 4, TILE_BRICK);
      setTile(8, 4, TILE_STEEL);

      setTile(2, 7, TILE_BRICK);
      setTile(2, 8, TILE_BRICK);
      setTile(2, 9, TILE_BRICK);
      setTile(3, 7, TILE_BRICK);
      setTile(4, 7, TILE_STEEL);

      setTile(10, 7, TILE_BRICK);
      setTile(10, 8, TILE_BRICK);
      setTile(10, 9, TILE_BRICK);
      setTile(9, 7, TILE_BRICK);
      setTile(8, 7, TILE_STEEL);

      setTile(6, 5, TILE_BUSH);
      setTile(6, 6, TILE_BUSH);
      break;

      case 8:
      setTile(6, 12, TILE_EAGLE);
      setTile(5, 12, TILE_BRICK);
      setTile(7, 12, TILE_BRICK);
      setTile(6, 11, TILE_BRICK);

      setTile(2, 2, TILE_BUSH);
      setTile(10, 2, TILE_BUSH);
      setTile(6, 2, TILE_STEEL);

      setTile(4, 4, TILE_LAVA);
      setTile(8, 4, TILE_LAVA);
      setTile(4, 8, TILE_LAVA);
      setTile(8, 8, TILE_LAVA);

      setTile(2, 4, TILE_BRICK);
      setTile(6, 4, TILE_BRICK);
      setTile(10, 4, TILE_BRICK);

      setTile(2, 6, TILE_STEEL);
      setTile(10, 6, TILE_STEEL);

      setTile(2, 8, TILE_BRICK);
      setTile(6, 8, TILE_BRICK);
      setTile(10, 8, TILE_BRICK);
      break;

      case 9:
      setTile(6, 12, TILE_EAGLE);
      setTile(5, 12, TILE_BRICK);
      setTile(7, 12, TILE_BRICK);
      setTile(6, 11, TILE_BRICK);

      setTile(2, 2, TILE_STEEL);
      setTile(3, 2, TILE_STEEL);
      setTile(9, 2, TILE_STEEL);
      setTile(10, 2, TILE_STEEL);
      setTile(4, 2, TILE_BRICK);
      setTile(8, 2, TILE_BRICK);

      setTile(4, 5, TILE_BRICK);
      setTile(5, 5, TILE_STEEL);
      setTile(7, 5, TILE_STEEL);
      setTile(8, 5, TILE_BRICK);
      setTile(2, 6, TILE_BRICK);
      setTile(10, 6, TILE_BRICK);

      setTile(4, 8, TILE_BRICK);
      setTile(6, 8, TILE_LAVA);
      setTile(8, 8, TILE_BRICK);
      setTile(2, 9, TILE_STEEL);
      setTile(10, 9, TILE_STEEL);
      break;

      case 10:
      setTile(6, 12, TILE_EAGLE);
      setTile(5, 12, TILE_BRICK);
      setTile(7, 12, TILE_BRICK);
      setTile(6, 11, TILE_BRICK);

      setTile(2, 2, TILE_BRICK);
      setTile(3, 2, TILE_STEEL);
      setTile(5, 2, TILE_BRICK);
      setTile(7, 2, TILE_BRICK);
      setTile(9, 2, TILE_STEEL);
      setTile(10, 2, TILE_BRICK);

      setTile(2, 4, TILE_BRICK);
      setTile(4, 4, TILE_STEEL);
      setTile(6, 4, TILE_LAVA);
      setTile(8, 4, TILE_STEEL);
      setTile(10, 4, TILE_BRICK);

      setTile(3, 6, TILE_LAVA);
      setTile(5, 6, TILE_BRICK);
      setTile(7, 6, TILE_BRICK);
      setTile(9, 6, TILE_LAVA);

      setTile(2, 8, TILE_STEEL);
      setTile(4, 8, TILE_BRICK);
      setTile(6, 8, TILE_STEEL);
      setTile(8, 8, TILE_BRICK);
      setTile(10, 8, TILE_STEEL);

      setTile(3, 10, TILE_BUSH);
      setTile(9, 10, TILE_BUSH);
      break;
    }
  }
}
