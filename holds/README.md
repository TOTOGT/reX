# holds/

One file per hold, named `<sha7>.md`. While a file exists here, no scheduled or manual run may merge any branch whose history contains that commit into `main`.

Each hold file states: the exact commit SHA, what verification is outstanding, who must supply it, and the date set.

Release: delete the file in a commit whose message cites the evidence (pasted raw output, hash match, etc.). Never release a hold on a summary of evidence.
