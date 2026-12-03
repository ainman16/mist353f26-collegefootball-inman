import pymssql

from get_db_connection import get_db_connection

def get_all_teams_by_conference(HomeTeamID:int, awayteamID:int, gameDate:date, GameStartTime:time, StadiumID:int):
    connection = get_db_connection()
    cursor = connection.cursor(as_dict=True)

    #Fetch all teams in the specified conference
    cursor.execute
    ("execute procScheduleGame @homeTeamID = %s, @awayteamID = %s, @gameDate = %s, @GameStartTime = %s, @StadiumID = %s", @gameID = @gameID output, @message = @message output;"
     "select @gameID as gameID, @message as message;",
      (HomeTeamID, awayteamID, gameDate, GameStartTime, StadiumID))
    
    result = cursor.fetchone()  #fetch the first row of the result table
    connection.commit()  #commit the transaction to the database
    cursor.close()
    connection.close()
    return {"gameID": result["gameID"], "message": result["message"]}

    