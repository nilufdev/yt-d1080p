import 'dart:io';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

// download yt video
Future<void> download(String url) async {
	var yt = YoutubeExplode();
	
	print('');
	print('Fetching video...');
	var video = await yt.videos.get(url);
	var title = video.title;
	var author = video.author;
	var duration = video.duration;
		
	//print('');
	//print('Fetching video...');
	print('');
	print('title: $title');
	print('author: $author');
	print('duration: $duration');
	print('');

	print('Gathering stream info...');

	var manifest = await yt.videos.streams.getManifest(video.id);
	var videoStreamInfo = manifest.videoOnly.withHighestBitrate();
	var audioStreamInfo = manifest.audioOnly.withHighestBitrate();

 //	print('Gathering stream info...');
	print('video stream info: $videoStreamInfo');
	print('audio stream info: $audioStreamInfo');
	print('');
	
	var videoFile = File('video.mp4');
	var audioFile = File('audio.mp4');	

  	// download video
	var videoStream = yt.videos.streams.get(videoStreamInfo);
	print('Downloading video...');
	print('');

	yt.close();	
}

//  merge audio and video files together into a single playable .mp4 file.
Future<void> merge(String title, File video, File audio) async {
	// todo
}

