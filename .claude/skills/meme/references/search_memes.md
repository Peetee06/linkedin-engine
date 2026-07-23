# /search_memes

Search for meme templates that can be captioned with the /caption_image or /caption_gif endpoints. This allows you to give users a search input to find which of the 1M+ templates from the Imgflip database they want to use. If you plan to use search-as-you-type and send multiple searches per user, you may want to use caching on your frontend. Do not cache the results globally for all users on your backend though, as memes are constantly updated.

IMPORTANT NOTE: The Imgflip database is user-generated content, NOT curated content. We have some basic mechanisms to help prevent spam/inappropriate/unauthorized content, but you may want to filter based on your own criteria such as language or number of captions (aka popularity).

Searching memes requires API Premium. First 200 searches per month are included, then $0.005 per search.

URL: https://api.imgflip.com/search_memes

Method: POST

## Input Parameters

| key | value |
|-----|-------|
| username | username of the imgflip account with the Premium API subscription |
| password | password for the imgflip account. As always, make sure password (and all the other parameters) are in the body of the POST request, not in the request url. |
| query | A text query to search the meme database for. Searches both names and alternate names. |
| type | [optional] The type of meme templates to search for. Valid values are "gif" or "image". Specify one (e.g. type=gif) or multiple separated by commas (e.g. type=gif,image). Defaults to "image". |
| include_nsfw | [optional] Use include_nsfw=1 to allow not-safe-for-work memes to be returned. Defaults to 0. NSFW memes may contain adult language, comedy, or minimal clothing, but should not contain porn or other content forbidden in the Imgflip Terms. |

## Example Success Response

box_count is the default number of boxes each meme uses. some memes have many text boxes

```json
{
   "success": true,
   "data": {
      "memes": [
      {
         "id": "61579",
         "name": "One Does Not Simply",
         "url": "https://i.imgflip.com/1bij.jpg",
         "width": 568,
         "height": 335,
         "box_count": 2,
         "captions": 1750 // estimated number of all-time captions of this meme, rounded
      },
      // probably a lot more memes here..
   ]
   }
}
```
