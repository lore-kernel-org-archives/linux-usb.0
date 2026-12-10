Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933424;
	b=HWkFCMakGyftnmhXjw+nlOiHKXa+IKLAhwv3nl0nHUyg3oPdsVg4qFP7dk7CKSaIrSfC
	 2XxU/7WjXjIj1RcA3B3qQ1sjOljslpqCpTwVc58kbDRXkVByRg4uuSOceneWM79caeGVV
	 Jdxj7cQB/J9HCjU9iMPLmrZapUNyDrahNFmqglunlfxNirfCN8d/ORpt62qlVqIH+3pft
	 Fquris9LaflyEwYw+1qdD9AdcKQKyASM9ip6RwoqAIozBlyyWvD7BKSzw1VRnQjfi2hZh
	 tKnPkQ6gVcYMR0G5JN8njKx2yiqdiKolz50l60FPuvKDaRoYc5ApS+0OQ72eBRxEqwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933424;
	h=DMARC-Filter:DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=ur0wK4jIjrm+SZ3Cc9d8DyUr9jbYqjZr6yKwFJk5GN8=;
	b=BZnXuc5lSIPlOEBOy9vm4PuofW4EDJhvXaiiGNIccRyI90Ymsappgo65+nyZS3MzbTDC
	 r4RE0VhpPB6JtsGNiHsVKBgy0/cQ7ZpqmdwfjM7rH9bR2JXD+7KaN50wxkhX0DX1Ienm0
	 aU4r5CUBwzNj8UIT+DD8pBVatLRkuRqxDCwjUr9lmtmPtkG1Qllv2z+oN0Guu1Pbq4mYY
	 j6eUHzr95R/+ycosQLsH6dDsgagRuIvkDIMCTiI1HcOgaOTLjMVvGxDYIGPCkdvgdQQ/1
	 S/4LIff4oOAqwkAuYxV0F7HlE4jpCERxgbP/LWaYShIaTBaoWRrOW3mAOZ3rSXBlZ9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=korsgaard.com;
	spf=pass smtp.mailfrom=korsgaard.com;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=PaUueVaQ;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B90606A31D
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 20:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2B90606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=korsgaard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=PaUueVaQ
DKIM-Signature: a=rsa-sha256; b=PaUueVaQ9uBoi6edKoiljGC6GiJxqpD/pNs2ZQpo6q6h9YyEM5hZlDubh4MFT9lZZW2G5C+8Lcs10+oP0GZJyEc4wiNc4fHW3uqgv6aqkwepGCyGdhuCc2OgWfkgWAuO8w6Ef9rNP2f468ab05KNtI0SL1UrpVawXNNM8AGApwqlrt6ZEQ2nFoaZxqUO4Q/aJseLTc49LMSui3nEWdBWnihmfOVYytlU/hMuCCab2PL/adC4XAkBf3sMnlbR3wVG55lRHbIcZ8s0SRS+eumS6oADQfhFFbJ2MM3wdncPS3+qIGujpIaD5bQcn6ABag5cFGTODTuEJ0fM9XGzmYGwAA==; s=purelymail2; d=purelymail.com; v=1; bh=ZhDI3K9h0TIKZRW5m8ZasqDxAyBGSXVWNBsMplkwgkE=; h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: linux-usb@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -718217786;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Thu, 10 Dec 2026 20:09:53 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
	(envelope-from <peter@korsgaard.com>)
	id 1xbkSd-000000001nK-2Ehm;
	Thu, 10 Dec 2026 21:09:51 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Lee Jones <lee@kernel.org>,  Jiri Kosina <jikos@kernel.org>,  Benjamin
 Tissoires <bentiss@kernel.org>,  Filipe =?utf-8?Q?La=C3=ADns?=
 <lains@riseup.net>,  Bastien
 Nocera <hadess@hadess.net>,  Ping Cheng <ping.cheng@wacom.com>,  Jason
 Gerecke <jason.gerecke@wacom.com>,  Viresh Kumar <vireshk@kernel.org>,
  Johan Hovold <johan@kernel.org>,  Alex Elder <elder@kernel.org>,  Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>,  "Mario Limonciello (AMD)"
 <superm1@kernel.org>,  Kwok Kin Ming <kenkinming2002@gmail.com>,
  linux-input@vger.kernel.org,  linux-kernel@vger.kernel.org,
  linux-usb@vger.kernel.org,  greybus-dev@lists.linaro.org,
  linux-staging@lists.linux.dev,  bpf@vger.kernel.org,
  stable@vger.kernel.org,  Jiri Kosina <jkosina@suse.com>
Subject: Re: [linux-6.12.y 3/4] HID: core: introduce hid_safe_input_report()
In-Reply-To: <2026-12-10-1-daily-reply-0008@kernel.org> (Sasha Levin's message
	of "Thu, 10 Dec 2026 13:40:32 -0500")
References: <87tsklwiek.fsf@dell.be.48ers.dk>
	<2026-12-10-1-daily-reply-0008@kernel.org>
Date: Thu, 10 Dec 2026 21:09:51 +0100
Message-ID: <875wx05240.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

>>>>> "Sasha" == Sasha Levin <sashal@kernel.org> writes:

Hi,

 >> Any ideas?

 > On 6.12, 6.6 and 6.1 the two HID fixes landed in the reverse order.
 > The June backport of
 > 2c85c61d1332 ("HID: pass the buffer size to hid_report_raw_event")
 > went in first and kept the memset() of short reports. Then the October
 > backport of
 > 0a3fe972a7cb ("HID: core: Mitigate potential OOB by removing bogus memset()")
 > (6.12.114, 6.6.160, 6.1.191) replaced that block with the hard -EINVAL
 > reject again. So hid_report_raw_event() on those trees drops short
 > reports that mainline, 7.3 and 6.18 still zero-pad, which is what you
 > are seeing.

Ahh yes, that makes sense - Thanks!

-- 
Bye, Peter Korsgaard
