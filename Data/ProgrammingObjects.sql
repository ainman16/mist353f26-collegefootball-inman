declare @StartDate date;


select U.AppUserID, U.FirstName, U.LastName, U.AppUserEmail, max (WPR.numberOfCorrectPredictions)
from WeeklyPredictionResults WPR join AppUser U on WPR.AppUserID = U.AppUserID
where WPR.StartDate = @StartDate
group by U.AppUserID, U.FirstName, U.LastName, U.AppUserEmail;




GO

create or alter procedure PROCGetAllTeamsInAConference
(
    @ConferenceName nvarchar(50)
)
as
begin
select UniversityName, TeamName
from Conference C inner join Team T
on C.ConferenceID=T.ConferenceID
where C.ConferenceName = @ConferenceName;
end;

go

create or alter procedure PROCGetAllTeamsInAConference
(
    @ConferenceName nvarchar(50) = null
)
as
begin
select ConferenceName, TeamName, UniversityName
from Conference C inner join Team T
on C.ConferenceID=T.ConferenceID
where conferenceName = IsNull(@ConferenceName, C.ConferenceName);
end;
/*
execute PROCGetAllTeamsInAConference @ConferenceName = 'Big 12';
*/


go

create or alter procedure procScheduleGame
(
    @HomeTeamID int, @awayteamID int, @gameDate date,
    @GameStartTime time, @StadiumID int, @gameID int output, @message nvarchar(1000) output
)
as
begin

     begin try
     
        insert into Game (HomeTeamID, AwayTeamID, GameDate, GameTime, StadiumID)
        values (@HomeTeamID, @awayteamID, @gameDate, @GameStartTime, @StadiumID);

        set @gameID = SCOPE_IDENTITY();
        set @message = 'Game scheduled successfully.';
    end try

    begin catch
        if error_message() like '%UQ[_]Game%'
        begin
            set @message = 'Game already scheduled for this time.';
            set @gameID = -1;
        end
        end catch

end;
/*
declare @gameID int, @message nvarchar(1000);
execute procScheduleGame @HomeTeamID = 10, @awayteamID = 12,@gameDate = '2024-12-01', 
    @GameStartTime = '19:00', @StadiumID = 1, @gameID = @gameID output, @message = @message output;
print @gameID;
print @message;
select * from Game;
select * from Game where GameID >=671; 
*/

GO

create or alter procedure procUpdateGameScores
(
    @GameID int, @HomeTeamScore int, @AwayTeamScore int
)
as
begin
    update Game
    set HomeScore = @HomeTeamScore, AwayScore = @AwayTeamScore
    where GameID = @GameID;
end;


go

create or alter procedure procRemoveFavoriteTeam
(
    @AppUserID int, @TeamID int
)   
as
begin
    delete from AppUserTeam
    where AppUserID = @AppUserID and TeamID = @TeamID;
end;