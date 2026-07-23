# /caption_image

Add a caption to an Imgflip meme template. Images created with this API will be publicly accessible by anyone through the url in the response - there is no "private" option. This does not mean these memes will be posted publicly though, one still needs to know the exact URL to find the image. If the image hangs around on Imgflip servers for a while and gets very few views (direct image views and image page views both count), it will be auto-deleted to save space.

For a working example of the API, you can check out this [old hubot script](https://github.com/dylanwenzlau/hubot-scripts/commit/6db48d050f32739dd4ba90b49df2ee8fbefecdb6) (don't use verbatim, replace the imgflip_hubot username with your own).

URL: https://api.imgflip.com/caption_image

Method: POST

## Input Parameters

All memes on Imgflip can have custom default font settings which will be used if you do not specify the exact settings you want. For example, this allows a meme such as Two Buttons to default to uncapitalized black text with rotation applied, because it fits the template better.

| key | value |
|-----|-------|
| template_id | A template ID as returned by the get_memes response. Any ID that was ever returned from the get_memes response should work for this parameter. For custom template uploads, the template ID can be found in the memegenerator URL, e.g. https://imgflip.com/memegenerator/14859329/Charlie-Sheen-DERP. Also, here is a list of the top 100 Imgflip meme IDs. |
| username | username of a valid imgflip account. This is used to track where API requests are coming from. |
| password | password for the imgflip account. As always, make sure password (and all the other parameters) are in the body of the POST request, not in the request url. |
| text0 | Top text for the meme (do not use this parameter if you are using the boxes parameter below) |
| text1 | Bottom text for the meme (do not use this parameter if you are using the boxes parameter below) |
| font | [optional] The font family to use for the text. Defaults to impact. You can also use "arial" or any of the 1,500+ Google Fonts which you can see in the font menu at imgflip.com/memegenerator. |
| max_font_size | [optional] Maximum font size in pixels. Defaults to 50px. |
| no_watermark | [optional] [premium only] Remove the imgflip.com watermark. First 100 per month included, then $0.01 per creation. |
| boxes | [optional] For creating memes with more than two text boxes, or for further customization. If boxes is specified, text0 and text1 will be ignored, and text will not be automatically converted to uppercase, so you'll have to handle capitalization yourself if you want the standard uppercase meme text. The API is currently limited to 20 text boxes per image. All options below are optional, except "text". The exception is that you may leave the first box completely empty, so that the second box will automatically be used for the bottom text. x, y, width, and height are for the bounding box of the text box. x and y are the coordinates of the top left corner. If you specify bounding coordinates, be sure to specify all four (x, y, width, height), otherwise your text may not show up correctly. If you do not specify bounding box coordinates, the same automatic default coordinates from imgflip.com/memegenerator will be used, which is very useful for memes with special text box positioning other than the simple top/bottom. |

### Example "boxes" array

(remember these are form-urlencoded, your code/library must output boxes[0][text]=XXX, etc.)

```json
[
   {
      "text": "One does not simply",
      "x": 10,
      "y": 10,
      "width": 548,
      "height": 100,
      "color": "#ffffff",
      "outline_color": "#000000"
   },
   {
      "text": "Make custom memes on the web via imgflip API",
      "x": 10,
      "y": 225,
      "width": 548,
      "height": 100,
      "color": "#ffffff",
      "outline_color": "#000000"
   }
]
```

## Example Success Response

```json
{
   "success": true,
   "data": {
      "url": "https://i.imgflip.com/123abc.jpg",
      "page_url": "https://imgflip.com/i/123abc"
   }
}
```

## Example Failure Response

```json
{
   "success": false,
   "error_message": "Some hopefully-useful statement about why it failed"
}
```
