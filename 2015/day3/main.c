#include <stddef.h>
#include <stdio.h>
#include <stdlib.h>

typedef struct {
   int x;
   int y;
} position;

typedef struct {
   position *positions;
   size_t    last_elmt;
   size_t    size;
} pos_tracker;

/**
 * Prints the position
 *
 * @param position pos
 */
void print_position(position pos)
{
   printf("x=%d y=%d\n", pos.x, pos.y);
}

/**
 * prints the whole tracker
 *
 * @param pos_tracker tracker
 */
void print_tracker(pos_tracker tracker)
{
   printf("size=%zu\n", tracker.size);
   for ( int i = 0; i < tracker.last_elmt + 1; i++ ) {
      print_position(tracker.positions[i]);
   }
}

/**
 * Init positions
 *
 * @param pos_tracker *tracker
 * @param pos *positions
 */
void init(pos_tracker *tracker, position pos)
{
   tracker->size           = 1;
   tracker->last_elmt      = 0;
   tracker->positions      = malloc(sizeof(position));
   tracker->positions[0].x = pos.x;
   tracker->positions[0].y = pos.y;
}

/**
 * returns 0 if the element is not inside the tracker 1 otherwise
 *
 * @param pos_tracker tracker
 * @param position pos
 *
 * @return int, 1 if element is tracked, 0 otherwise
 */
int is_tracked(pos_tracker tracker, position pos)
{
   for ( int i = 0; i < tracker.last_elmt + 1; i++ ) {
      if ( tracker.positions[i].x == pos.x &&
           tracker.positions[i].y == pos.y ) {
         return 1;
      }
   }
   return 0;
}

/**
 * adding a position to the tracker
 *
 * @param pos_tracker *tracker
 * @param pos position
 */
void add_position(pos_tracker *tracker, position pos)
{
   if ( is_tracked(*tracker, pos) ) {
      return;
   }

   tracker->last_elmt++;

   if ( tracker->last_elmt > tracker->size - 1 ) {
      tracker->size *= 2;
      tracker->positions =
         realloc(tracker->positions, sizeof(pos) * tracker->size);
   }

   tracker->positions[tracker->last_elmt].x = pos.x;
   tracker->positions[tracker->last_elmt].y = pos.y;
}

/**
 * move the position
 *
 * @param position *pos, desc
 * @param char c, desc
 */
void move(position *pos, char c)
{
   switch ( c ) {
      case '<':
         pos->x--;
         break;
      case '>':
         pos->x++;
         break;
      case 'v':
         pos->y--;
         break;
      case '^':
         pos->y++;
         break;
   }
}

int main(int argc, char *argv[])
{
   printf("-- [[ Start of the program ]] --\n\n");

   pos_tracker part1_tracker;
   position    part1_current_position = { .x = 0, .y = 0 };

   size_t      iter = 0;
   pos_tracker part2_tracker;
   position    part2_santa_current_position     = { .x = 0, .y = 0 };
   position    part2_robosanta_current_position = { .x = 0, .y = 0 };

   init(&part1_tracker, part1_current_position);
   init(&part2_tracker, part2_santa_current_position);

   FILE *f = fopen("./input.txt", "r");
   char  buffer[4096];
   while ( fgets(buffer, sizeof(buffer), f) != NULL ) {
      for ( int i = 0; buffer[i] != '\0'; i++ ) {
         // part1
         move(&part1_current_position, buffer[i]);
         add_position(&part1_tracker, part1_current_position);

         // part2
         if ( iter % 2 == 0 ) {
            move(&part2_santa_current_position, buffer[i]);
            add_position(&part2_tracker, part2_santa_current_position);
         } else {
            move(&part2_robosanta_current_position, buffer[i]);
            add_position(&part2_tracker, part2_robosanta_current_position);
         }
         iter++;
      }
   }
   printf("nb_elements (part1) = %zu\n", part1_tracker.last_elmt + 1);
   printf("nb_elements (part2) = %zu\n", part2_tracker.last_elmt + 1);

   printf("\n-- [[ End of the program ]] --\n");

   return 0;
}
