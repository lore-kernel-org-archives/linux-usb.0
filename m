Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258729;
	b=4bKAxVOm8WsI2rQGHyB1SC6W0ptLfva1SOh995FN0W/GvWnKEGVCJSNxqnroqvtWFO1Y
	 kS3W9x8pb6s3EfcM2zDmnKPx95wBo5iVaw3XMH3cZyijmbzF6B6PdtHoJQxNJn1W8DAxx
	 hHpmPGuo4HNw8VrQy9J057POSOulFtaSTAWJVIbRM2TkIloPEij8adS4NVTfEKdxUJ8Ys
	 PIgULSi4W6biEjEs9gFS+nQCGaQBz0BaFnMTW2sjhu1/LiVVUh+bDaEZAEQttmd4iQxhF
	 1y+UtPGfOmhwY409NcUzY+D1oaGlVlpRpKSNukEK33bbgrl8WcESH8YwFfuoB85mVOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258729;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=UEeVPSt/OPxD76IRPmC8AMsNqW6is/5RiPl9pCiae+8=;
	b=t1jRQyCQwlf3VQo+yK/JYGglOWFKsQ2she6Wh4XJgIfoS4/sD2cudoz4FlxLJtn0gpIM
	 2eIVmTogP8iTD3EFyJEtuENqpyW/HIggpw2zbwr1NRKKyZHLyMU47raSflPXPSTO+OP/W
	 2K2HIvEvHKb5jg7nOFyA7UW5PTQ2sXtQ2OA576El++79SeIIeBaqn6m9jNW+AtxYDw7B1
	 eVn2iua1mi4BUutRWdF5Yvq+z/zW3oUbN575ifczq30E3gXKIIliGulevfDQzGlm4swjW
	 /wWy8vrAD+C3+SSPBVLcHukECR2ptaQl/37iiRtcorsm0JeRsSx7PwQihwUj8i+FRvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=marulee.dev;
	spf=pass smtp.mailfrom=em1321796.marulee.dev;
	dkim=pass header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=LQzfzfN8;
	arc=none smtp.remote-ip=158.120.83.83
Received: from a4i851.smtp2go.com (a4i851.smtp2go.com [158.120.83.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 273EE606A339
	for <linux-usb@vger.kernel.org>; Mon, 14 Dec 2026 14:32:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 273EE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=marulee.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1321796.marulee.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=LQzfzfN8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marulee.dev;
 i=@marulee.dev; q=dns/txt; s=s1321796; t=1797258728; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=UEeVPSt/OPxD76IRPmC8AMsNqW6is/5RiPl9pCiae+8=;
 b=LQzfzfN8pPKzhVek1cUCzByIVPCxXzIaWz/ybeOsxirmCeWDp+IobecWf/BoVN95+IL/2
 apTzlFrBQxhpKm2M++Pg6G5IJQ7UmJqBRa3nOSyGYtHR4lVmMybM3gM1PgSl0CsrI/ayLfG
 X9zvFq5QXgZRhc6aOZvBMliZAbIvXPwo0NAx0WAQSO2YD+LPy70d36gLhBo/jgOHdaWChnT
 1xQwLTqWYqNKTqJ7Yv46cZ9/P7slgJB01RIv8sm0vceXSZOG32GuzQbZ9zqZBuW9CrTKw+u
 y4R2njOAIjnhhfTlbo/8Nk070ls0+PHmIP6VMFPvKw67wSxHsrDFrca3bnoA==
Received: from [10.158.251.100] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <contact@marulee.dev>)
	id 1xd75t-4o5NDgruafq-qc1i;
	Mon, 14 Dec 2026 14:32:02 +0000
From: Yongjin Lee <contact@marulee.dev>
To: gregkh@linuxfoundation.org
Cc: valentina.manea.m@gmail.com,
	shuah@kernel.org,
	i@zenithal.me,
	linux-usb@vger.kernel.org
Subject: Re: [PATCH v2] usbip: stub: reject ISO frames outside the transfer buffer
Date: Mon, 14 Dec 2026 23:31:37 +0900
Message-ID: <20261214143137.1183-1-contact@marulee.dev>
X-Mailer: git-send-email 2.47.1.windows.1
In-Reply-To: <2026121419-result-dizziness-3cde@gregkh>
References: <55435fd3-e6b6-4e14-946a-3764910ebf93@marulee.dev>
 <ecf6252f995c803b8fc34999f6f3082ca6a80674.1797187895.git.contact@marulee.dev> <2026121419-result-dizziness-3cde@gregkh>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1321796m:1321796ahC1hyf:1321796sl7YMZq8cH
X-smtpcorp-track: 6y2ET3SHNR1L.aZfhPGJYRGpl.1hCY8wfMJRA

On Mon, Dec 14, 2026 at 02:39:19PM +0100, Greg KH wrote:
> That is not hwo to reference commit ids, please fix your LLM.  Actually,
> just delete this whole changelog and write it all in your own words
> please.

Yes. First, I am sorry. I wrote the changelog with an LLM. I will write
v3 myself.

To be honest, I am a high school student in Korea and did not have much
time because of second-semester final exams, so I left my home lab
running (a serial adapter connected to my computer, a Raspberry Pi
running Ubuntu Server 26.04.2 LTS, my computer and an LLM) and went to
study. (Korea is a country that is crazy about exams, so studying is
treated as very important.)

I started looking into this as follow-up research after reading a
write-up about the USB2Shell vulnerability. But I think I mistook a
regular bug for a vulnerability here.

> Why are you allowing a connection to spam the kernel log?

Right after that dev_err(), the patch I sent closes the connection with
SDEV_EVENT_ERROR_TCP. So I made it one line per connection. Your quote
is cut at the dev_err() line, so I think it is possible that you did
not see that part. But if the peer keeps reconnecting, the line is
printed again, so for v3 it seems better to rate limit it or to remove
the message.

> How did you test this and not see this happen?

For testing, one malformed request was sent in a QEMU VM, and I
observed one log line and the connection closing (EOF). I did not test
repeated reconnects. This is what the test record from Dec 13 shows (I
like documentation, so I write down almost everything). When the LLM
gives me a patch or a report, I read it after I get home (usually
around 2 or 3 a.m., and I am not thinking straight at that hour,
because I come home from studying) and then post the patch. It seems a
hallucination happened in my head too.

Sorry, my English is really bad, so I wrote this in Korean and used an
LLM to translate it.
