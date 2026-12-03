select * from Conference;
select * from Team;
select * from Stadium;
select * from Game;

go


create or alter procedure procGetAllTeamsInAConference
(
    @ConferenceName nvarchar(50)
)
as
begin
select UniversityName, TeamName
from Conference C inner join Team T
on T.ConferenceID=C.ConferenceID
where C.ConferenceName = @ConferenceName;
end;

--execute procGetAllTeamsInAConference @ConferenceName = 'Big12';