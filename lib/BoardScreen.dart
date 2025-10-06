import 'dart:math';

import 'package:flutter/material.dart';
import 'package:myapp/CellState.dart';
import 'package:myapp/SudokuCell.dart';
import 'package:myapp/NumberInputModal.dart';

class BoardScreen extends StatefulWidget {
  final int data;
  const BoardScreen({super.key, required this.data});

  @override
  State<BoardScreen> createState() {
    return _BoardScreen();
  }
}

class _BoardScreen extends State<BoardScreen> {
  // The 9x9 matrix representing the Sudoku board's data.
  // A '0' represents an empty cell.
  List<List<int>> matrix = [
    [0, 0, 0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0, 0, 0],
    [0, 0, 0, 0, 0, 0, 0, 0, 0],
  ];

  List<List<CellState>> boardState = [];

  @override
  void initState() {
    super.initState();
    for (int num = 0; num <= widget.data; num++) {
      int row = Random().nextInt(9);
      int col = Random().nextInt(9);
      matrix[row][col] = Random().nextInt(9) + 1;
      

    }
    
    boardState = List.generate(
      9,
      (row) => List.generate(9, (col) {
        final bool check;

        if (matrix[row][col] != 0) {
          check = true;
        } else {
          check = false;
        }

        return CellState(
          value: matrix[row][col],
          isVisible: check,
          isDefault: check,
        );
      }),
    );
  }

  Future<void> _onCellTapped(int row, int col) async {
    print('Tapped on cell ($row, $col)');

    CellState cell = boardState[row][col];

    // Only show the dialog for non-default cells.
    if (!cell.isDefault) {
      final int? result = await showDialog<int?>(
        context: context,
        builder: (BuildContext context) {
          return NumberInputModal();
        },
      );

      if (result == null) return;

      if (result >= 0 && result <= 9) {
        // check for row, col, and 3x3 matrix here
        // if any  matches (dupes) are found, simply return
        for(int i = 0; i < 9; i++){
          if(matrix[row][col] == matrix[i][col] && i != row){
            print("Invalid Number!");
            return;
          }
        
        }
        for(int j = 0; j < 9; j++){
          if(matrix[row][col] == matrix[j][col] && j != row){
            print("Invalid Number!");
            return;
          }
        }

        if(row <= 2){
          if(col <= 2){
            for(int i = 0; i < 3;){
              for(int j = 0; j < 3;){
                for(int j = 0; j < 3;){
                  if(matrix[row][col] == matrix[i][j] && (i != row && j != col)){
                    print("Invalid Number!");
                    return;
                  }
                }
              }
            }
          }
          else if(col <= 5 && col >= 3){
            for(int i = 0; i < 3;){
              for(int j = 0; j < 3;){
                if(matrix[row][col] == matrix[i][j] && (i != row && j != col)){
                  print("Invalid Number!");
                  return;
                }
              }
            }
          }
          else if(col <= 8 && col >= 6){
            for(int i = 0; i < 3;){
              for(int j = 6; j < 9;){
                for(int j = 0; j < 3;){
                  if(matrix[row][col] == matrix[i][j] && (i != row && j != col)){
                    print("Invalid Number!");
                    return;
                  }
                }
              }
            }
          }
        }
        else if(row <= 5 && row >= 3){
          if(col <= 2){
            for(int i = 3; i < 6;){
              for(int j = 0; j < 3;){
                for(int j = 0; j < 3;){
                  if(matrix[row][col] == matrix[i][j] && (i != row && j != col)){
                    print("Invalid Number!");
                    return;
                  }
                }
              }
            }
          }
          else if(col <= 5 && col >= 3){
            for(int i = 3; i < 6;){
              for(int j = 3; j < 6;){
                if(matrix[row][col] == matrix[i][j] && (i != row && j != col)){
                  print("Invalid Number!");
                  return;
                }
              }
            }
          }
          else if(col <= 8 && col >= 6){
            for(int i = 3; i < 6;){
              for(int j = 6; j < 9;){
                for(int j = 0; j < 3;){
                  if(matrix[row][col] == matrix[i][j] && (i != row && j != col)){
                    print("Invalid Number!");
                    return;
                  }
                }
              }
            }
          }
        }
        else if(row <= 8 && row >= 6){
          if(col <= 2){
            for(int i = 6; i < 9;){
              for(int j = 0; j < 3;){
                for(int j = 0; j < 3;){
                  if(matrix[row][col] == matrix[i][j] && (i != row && j != col)){
                    print("Invalid Number!");
                    return;
                  }
                }
              }
            }
          }
          else if(col <= 5 && col >= 3){
            for(int i = 6; i < 9;){
              for(int j = 3; j < 6;){
                if(matrix[row][col] == matrix[i][j] && (i != row && j != col)){
                  print("Invalid Number!");
                  return;
                }
              }
            }
          }
          else if(col <= 8 && col >= 6){
            for(int i = 6; i < 9;){
              for(int j = 6; j < 9;){
                for(int j = 0; j < 3;){
                  if(matrix[row][col] == matrix[i][j] && (i != row && j != col)){
                    print("Invalid Number!");
                    return;
                  }
                }
              }
            }
          }
        }
        }
        setState(() {
          cell.value = result;
          if (cell.value != 0) {
            cell.isVisible = true;
          } else {
            cell.isVisible = false;
          }
        });
      }
    }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sudoku!')),
      body: Center(
        child: AspectRatio(
          aspectRatio: 1.0,
          child: Container(
            padding: const EdgeInsets.all(8.0),
            child: GridView.builder(
              itemCount: 9,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                mainAxisSpacing: 2.0,
                crossAxisSpacing: 2.0,
              ),
              itemBuilder: (context, quadrantIndex) {
                final int startRow = (quadrantIndex ~/ 3) * 3;
                final int startCol = (quadrantIndex % 3) * 3;

                return Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black, width: 1.5),
                  ),
                  child: GridView.builder(
                    itemCount: 9,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                        ),
                    itemBuilder: (context, cellInQuadrantIndex) {
                      final int row = startRow + (cellInQuadrantIndex ~/ 3);
                      final int col = startCol + (cellInQuadrantIndex % 3);
                      final cellState = boardState[row][col];

                      return SudokuCell(
                        value: cellState.value,
                        isVisible: cellState.isVisible,
                        onTap: () => _onCellTapped(row, col),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

/*
for (int i = 0; i < 9; i++) {
        for (int j = 0; j < 9; j++) {
          matrix[i][j] = Random().nextInt(10);
          if (matrix[i][j] != 0) {
            visibilityMatrix[i][j] = true;
          }
        }
      }
*/
