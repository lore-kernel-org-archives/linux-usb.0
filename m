Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896923;
	b=U3j3JpS836zkvxe/Z96l5Nst5prD68/tsf3TLqhfQQpMQ3XJ+7kfPZ4VLYY0tXyrNIY6
	 C3PjVskBmY0gW9d22nBOmVbbKy/6Q4s3hwazVq4p6aNPJnWR+20uh2dlYxJ2ILjXSv4f1
	 Jlig3lu8kjWYwj2Hk5rJp2mX78QdCHdalSh0LJ8S0dBGmoc3kCx+e/SnXi4zqn6+l3QWK
	 LPxLikFt9C72Vck+CaDtCLKPhkiZrtc0Opid4FMpcO5SJn/u7nEqh1j5mG1jmqeB4NqBq
	 8dh/H17AmzPP4OllROn5WM6qG91fLpM00/SzhZ9ttkww8+lzHQa15krGxbaSAZSFtFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896923;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=S6tvPSxPKx9dvGA7ZQbkMlE7AezZJdowkmBf9FnEkOw=;
	b=RxE67mltQjEYL++imPrlsY/9dITMCfhfGv6HjiImq7Q/mGq54gbSPVcWhaLjgCozfDdm
	 Md1hQZyhIF7HOYDy2tfunFQJKNJKp6PA3ocjm0NVdpSKETeI2KteWJpjZvvurLQPQLmWQ
	 5q0/wzvo3fM/hqa2qdewOoXdha+p1zBzwaMhwd104YsGXtG3OlY3qjd605XRahLM4Mv00
	 y0PatJbIN7P27HvPuAQauMyJTRa2XgJJnDDf3sy+d9rBiLA5a7+B0X6JUtlHqefvCFcdE
	 3FBABtVtuUlOc9Ag+lBqPymr/TL/D4Fi//CJvTy/Ru9aI+50unABJpunaeEpCGoHl6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpNp6ZI5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33480606A31F
	for <linux-usb@vger.kernel.org>; Sat,  2 Jan 2027 13:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpNp6ZI5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB8CF1F000C4;
	Sat,  2 Jan 2027 13:35:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798896922;
	bh=S6tvPSxPKx9dvGA7ZQbkMlE7AezZJdowkmBf9FnEkOw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=KpNp6ZI5IKhNzPbNoZl0VNd72EqxMgY/2QRD9yw70r6wRakNpXDSwvcR2DWPBTYnt
	 25dCOogcrNnFJQ3WNhOIs3qrxrhPFsDBusoYO2bEqZrgdJcIrC4QhDfbZRim7Q7Mpu
	 Kcb3ldE+zMzTHW1zES3WOilyGnr5vBj40455A5/pR/VvkviyjLNUCqDPt3TN5D0cKJ
	 couiznRHh1NEX5UjJyE5Oz+bHXk6nMS9xc2wn1fd4R66AKq1x2LyrAjzzDq9Lqc8B/
	 +jCv+szc9iQOeKd9hjIr8qzN/o1t7pFjVaMC8Yt3E/IJXoZvYE5xCq6C0pAyetV3QI
	 TICfG9r+4NRfQ==
Date: Sat, 2 Jan 2027 15:35:19 +0200
From: Mika Westerberg <westeri@kernel.org>
To: Ariel Elkin <ariel@arivibes.com>
Cc: andreas.noever@gmail.com, YehezkelShB@gmail.com,
	linux-usb@vger.kernel.org
Subject: Re: Direct TB1 support on AMD Pink Sardine via Apple A1790?
Message-ID: <20270102133519.GA253857@baal.lan>
References: <fd53f19a-a328-47c1-93e9-e4f6f3bfe6da@arivibes.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <fd53f19a-a328-47c1-93e9-e4f6f3bfe6da@arivibes.com>

Hi,

On Sat, Jan 02, 2027 at 12:47:39PM +0100, Ariel Elkin wrote:
> Hi all,
> 
> Can Linux bring up a direct Thunderbolt 1 link on AMD Pink Sardine
> through Apple's A1790 (TB3 to TB2) adapter, or is there a known
> hardware or firmware limitation?

It should but it depends on if the firmware can bring TB1 link up first.
Some systems don't do so there is nothing we can do. Once the linki is
up then it should work.

You should see it the same way as any TB/USB4 device.
