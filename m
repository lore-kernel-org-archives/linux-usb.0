Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599188;
	b=5Vn0z2SI+pRDucXqSuL7PcZgnCyU8/8Ic6VX3uBVZq5GA8WbLwn4wyjzv1tmK0HTWhGy
	 ShYKdQfp1AqzNBaCJZiYrn4bXOutlbuhyPy+jkILQ7rg/R21mylqv609Epnsox6NR7Fdp
	 2609dnVtxBQAQ+vF7w30c1k7byYyIBqR8Qxcs5uzw/MNwa2gijmNXGstvR7BWkcKDqjig
	 1FFxfB5ZKdpP6m6Gg+gnBuWYnrKFvi3sndmZ8zslnVIEiyqkOSjo8eTyGRKuCWl/hhzl0
	 t8kuUjquBJw49yaaNfFtsSIqz8Xrqdn4Du9mHHZ4ePZnW8U3404L0+Z7ty5cjvEnETQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599188;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=EVvCMP3OkzIozBqs0WHgvt2CgCTTd2qdPjW6P9KKfTA=;
	b=e9CxI3xEqcBj38Lxd+rv4IXY5xSTqCcnGP0CwOHmXAJZdKpwIc9Lyc0VwhPV3K8v/rGQ
	 CCkPgifwLUeiAlGV35GHiJhsRCDDvXvWGxQzf1y3BbI+bz6n6O3jg45DYMhVVXZE7vtZ/
	 xWFdehgIqasQ7iMbzFqIaW+gZWvAxyGKyYCOuoJWGQummk/lFsHNJf005lFUXrCxHJOH8
	 3cCh4I6mlPUUV5u4RRjKDrYSMmPv+E+k3F13Q4NgBFOwjxeNgDG98Uu2cyh/MZQE5B4Li
	 qvPMLrYygKt+13e8ERwdYTCREq+bVY+07v2VGbH6TWlrgpcGhWUFwdpZhOLyZA22a7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvU+MQEh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2845606A691
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 13:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FvU+MQEh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13FAB1F000DB;
	Fri, 18 Dec 2026 13:06:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797599188;
	bh=EVvCMP3OkzIozBqs0WHgvt2CgCTTd2qdPjW6P9KKfTA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FvU+MQEhzSlNvUj+7kb6ScaUQH9W+EqLBgL4w3fRzfwAtz2e9/zPvHJ8sqr9K+IY2
	 oyJaI1UssEYoo0IKvv9n1izsPGe7kvDvvxbdL0gnAiQQHbQRBQd+1y0tT8PbPemzii
	 Xy2w5vZw2wzpgPtPuludCIkRm1vAl7HfliqxHXX3OvsVWiXVGXwVnSDI0j/IMwnFQs
	 w+Q/T6+YtQ2zfb0nX4IIg3wqBfL5dW+IG3EHowtVnJV7ubZ/G9oZH6/PiONoHjcPSC
	 vLh7qyNBY6mkrGVeEhz5eBOsFIBPFRTzsvkeGzCSN83AVdt+ChUVKmKtsVj7GRLh2k
	 zKnfwOjtQedaA==
Date: Fri, 18 Dec 2026 15:06:23 +0200
From: "westeri@kernel.org" <westeri@kernel.org>
To: "Hu, Yuran (CW)" <yuran.hu@hp.com>
Cc: "andreas.noever@gmail.com" <andreas.noever@gmail.com>,
	"YehezkelShB@gmail.com" <YehezkelShB@gmail.com>,
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	"chunfeng.yun@mediatek.com" <chunfeng.yun@mediatek.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	"Gagniuc, Alexandru" <alexandru.gagniuc@hp.com>,
	"Yu, Zhiwei (Thin Client Linux)" <zhiwei.yu@hp.com>
Subject: Re: [PATCH] thunderbolt: Allow link retraining on system resume
Message-ID: <20261218130623.GA13546@qnap.lan>
References: <MW4PR84MB13699F59DA73CE3786AC2162EF5D2@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>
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
In-Reply-To: <MW4PR84MB13699F59DA73CE3786AC2162EF5D2@MW4PR84MB1369.NAMPRD84.PROD.OUTLOOK.COM>

Hi,

On Thu, Dec 17, 2026 at 08:56:00AM +0000, Hu, Yuran (CW) wrote:
> Resuming from s2idle can disconnect a USB4 dock that is still attached.
> This was reproduced on three AMD hosts spanning two SoC generations and
> with two HP Thunderbolt 4 G6 dock models. The affected links enumerate
> 0x1da0:0x8835 retimers at both the host and dock ends.

Did you use the same cables or you varied them?

> On the first resume after retimer enumeration, the port reports
> CONNECTING, drops back to UNPLUGGED for about 2.4 seconds, then reports
> CONNECTING again before reaching UP at about 4.1 seconds. After ten
> 100 ms polls, tb_switch_resume() has already reported "lost during
> suspend, disconnecting" and torn down the dock's USB3 tunnel. When the
> dock is rediscovered, the retimers are scanned again, so the next resume
> repeats the disconnect.

This is not normal. Rather it points to link instability, due to bad
cable or something. Also could be PD/retimer related. Does the same
happen if you put the domain into D3cold runtime (aka runtime suspend)
and then plug in the device?

Can you share full dmesg with the issue reproduced so that you have
"thunderbolt.dyndbg=+p" in the kernel command line?
