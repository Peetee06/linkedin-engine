# /get_memes

Gets an array of popular user-uploaded memes that may be captioned with this API. The size of this array and the order of memes may change at any time. When this description was written, it returned 100 memes ordered by how many times they were captioned in the last 30 days. Additional properties other than those listed below may be added in the future without warning, so do not assume the JSON structure of each meme will never have new properties.

URL: https://api.imgflip.com/get_memes

Method: GET

## Input Parameters

Note: GET requests should include parameters in the URL.

| key | value |
|-----|-------|
| type | [optional] The type of meme templates to return. Valid values are "gif" or "image". Specify one (e.g. type=gif) or multiple separated by commas (e.g. type=gif,image). Defaults to "image". |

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
            "box_count": 2
         },
         {
            "id": "101470",
            "name": "Ancient Aliens",
            "url": "https://i.imgflip.com/26am.jpg",
            "width": 500,
            "height": 437,
            "box_count": 2
         }
         // probably a lot more memes here..
      ]
   }
}
```
