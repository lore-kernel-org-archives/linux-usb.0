Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796761971;
	b=3Y+M9U4/umwDmyds5JEK6GeeBBXb29OP0lHzwEDrN7EOgmQOPlP7koORIXiou7Z29jcG
	 xEytFUGnKubXvFxSpE1pobsbogcp1XXINtSsA7/5E6Ns1HOc6UDcU60rZgYnddp0Ehhvv
	 EtnRmQi2wc/q9O/TcGHmBnqRs5Ah37MSeVEyldrj+iF4rEEKMPiCzzi0DVCbppSmGLh9N
	 PTS+mU79r9eBqYHu4fnfcf6ZDnMfYIFtho/GwfudSTqzHWmG0VaM16aD9Nvd01+68zgBD
	 saoHoRRCIp0DPCgswPPUsqKYUr15awKzoJp3lfiDlww2TYMfxuTxc3Zh0mc0SsgMPGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Sm0GWN1GRXirm878HG07bRdWoPJb2WzpjI0QetuM1/c=;
	b=fAA3HgCru5iZ7ZHD274D64WqxmwGoj/kVCqmhftIFiTKR+4jPLmg8Q6Y6c4tPFZe8M5L
	 QuCIjWc31Ar6iZBjIiqOcU/P0rp812or2QEzdeg0Fk9C8AhQZc0u+CzJRzwAFvg7A8AnV
	 tzpBG0soC6eP5uFodFhkm13QbQzoM5ZjfmcJPU+ctz8QGtaqKPAw2xfknv7chl3ueB0uq
	 7EO4TSl0TMZf1n0bIb5ymLLsrVYjJdbrBwrCmM9Sb6hqRf8zS7eHa24qsWGbVcD9+vNLO
	 jmgADl98KcjLxdZZzG1spTaYOUo5C0wqwUHVGP8/xj7vbK/aJoDHITQnIJMsIJo2ihA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=PwnEAuwc;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75716606A31D
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 20:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75716606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=PwnEAuwc
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55e5a699464so2124801cf.3
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 12:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1796761965; x=1797366765; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Sm0GWN1GRXirm878HG07bRdWoPJb2WzpjI0QetuM1/c=;
        b=PwnEAuwcOEgxJ25Y4BXzhhHe39PDgaefsXQqFFQjCPnZb1laT+SnISGihe1gRhGd/i
         KGkaqqvHBVdMc367nrOoEkI15XFVzoIuE6LWVEaFPE5Q58WmSaZzitpCQDdxd9TwJwCy
         5CVzYq29lv2CsXnHxDh6AR48rlL/yiJCmFPaAXL+B6NGGgthNRHItFnAZbCyuESz1i6L
         MM1XLcueBotMYRLMGH/k/4sKIa+0norFIrE/meRatlZ3FHFeCA4Q/wQqPD4OV+NK/lXC
         A+A5eRcWm8mamtoAvb7XY3h36apX823w7mdR+OTicarYfZrhupDqA6C5BgvLurxc0EMA
         mJUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796761965; x=1797366765;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sm0GWN1GRXirm878HG07bRdWoPJb2WzpjI0QetuM1/c=;
        b=tRmh3G+AjyDZRPiP5jjfCNzjHoiHS15HUqooceMVx8QKSPVSymPZcmCbozaSD//j7v
         L2LdvRaM5UHfEqtmLMNh7TRnZtlGt547aKBOFHmxOiedI6qr/8ZgSSwbGRR5OiWp45Jx
         dUoAr9PDohkiqYH/aF8t60HTE+cUdicjuW87Lp6di3sPrixcbeQ9ppN2zm5DzXSh8QbB
         jA5K0zkqEhLjioyNnk9XXHqVOunr0NUwMBvXSVAluwjebMQPJrtD2XcJCjNycur13KHt
         PX0iVAUKu/dWYUANcQ5TDVssDa6wl6aehHUMUFWF6S8p4FwRGn9ZEW6TChbwObpoPsVQ
         BOgA==
X-Forwarded-Encrypted: i=1; AL+hErEz98L/OOMYmQJlE6svsL5sjJbgJH4mdF3tW0A4Cvi9JTdXZQvIVNj81NwlCwLNi8f0lWCLABwxyOc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+YAt4bEQSD36d2tl5kJFGb25AJQGC9u2IihfLLHcqSOrIG+kTZ
	SkgM/gKMPcCiUMCyeyw4Hj9f9GGfC1yP5Uphhjztzbs1KvPY5k8FImWzA7RqjtaCCg==
X-Gm-Gg: AZFdTZd96F7RteKjVlvzgpUMilcJrdbeABLhh+hWHFVOYI3kk0QrC+0O1dFabXdNKOU
	GcXILX5Zsg74ZCtB60eCdoM8shLHbb4SGA759pJO4a07s1sMk+hLuabnkvKNgfgsfk5Gzm6YKel
	tFr7LOEC2X5ideX4aNureTrEliStIHexQCPr/ZlIbkDIVehdZ6c3zkCjN3sIHBshJQZSONF8r6E
	GK99oaoxZ1FfKoO3ZP8uxN+3Vp59ewlFBhI+7qLTyHoe8GxXtyk2VVxa96UERri5AWrPdIifGhc
	1wQ34yjYcOn07mx3rv8f3l6kuoxqsD0kr8sgOEXcFGgA0ithZm9y0ziyIABO2M4BFwsI2nuOydW
	1CXNBXmfRTMcrOq7dHwcu3Yq2zCta0WVJ6/gJnNv2pyJU4qP2EMwoCLusxJQm43+lch1TmXO/ir
	352RzY8JjTAqoqmhCQlC6tnyZt6GI5fL3vn23fkachRG/tUwEQOm/FXSWcm7Em1GrHmG6ACw9Xc
	WxephCji7RYkUDtCdiAKDoDbbRggNhZpzkeALboV/S9fIFtBBXcW9jPP73qoevh1PLKto+P3h7G
	5AwM9aVQJReyNWNZTqEKFSd89vtr
X-Received: by 2002:a05:622a:90b:b0:533:2c5b:d668 with SMTP id d75a77b69052e-55e7da3aa11mr2989931cf.30.1796761965222;
        Tue, 08 Dec 2026 12:32:45 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::9a34])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c48ca07sm4694601cf.22.2026.12.08.12.32.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 12:32:44 -0800 (PST)
Date: Tue, 8 Dec 2026 15:32:41 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Mateusz Sikora <ms1qaz@gmail.com>
Cc: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/5] USB: core: add helpers to kill and poison several
 urbs at once
Message-ID: <ca31fc3d-db0e-4fc7-a9a6-674e33ac7d56@rowland.harvard.edu>
References: <20261208160626.17200-1-ms1qaz@gmail.com>
 <20261208160626.17200-2-ms1qaz@gmail.com>
 <981d4d69-7636-48d7-818e-3968f17fe290@rowland.harvard.edu>
 <CAJVRaEUaMBCnxB2zFup-siSjEW4eOLvznLZeXOHDe1q7K7F8tQ@mail.gmail.com>
 <d4ef5b8b-726b-4ad4-94a6-3d93ffc120ac@rowland.harvard.edu>
 <CAJVRaEXtBKMq=QjiYNGXmLP7WBeFzu-p_UTu9gYcitQWs301bQ@mail.gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAJVRaEXtBKMq=QjiYNGXmLP7WBeFzu-p_UTu9gYcitQWs301bQ@mail.gmail.com>

On Tue, Dec 08, 2026 at 08:23:10PM +0100, Mateusz Sikora wrote:
> On Tue, Dec 08, 2026 at 11:41:16AM -0500, Alan Stern wrote:
> > If that is the typical pattern, you could add an argument to specify
> > which URB in the array was submitted most recently.  Then unlink them
> > in reverse order, starting with that entry and going down to 0, then
> > starting from the end and going back to the specified entry + 1.
> 
> It is the pattern while data keeps coming, but not after a throttle:
> both drivers then resubmit the free urbs in array order
> (usb_serial_generic_submit_read_urbs() and acm_submit_read_urbs()), so
> if the free ones wrap around the end of the array, the most recent
> submission no longer gives the order. Both drivers would also have to
> start tracking that index.
> 
> As it only matters for cdc-acm, only on close, suspend and disconnect,
> and only during the unlink loop, I'd rather keep the plain reverse
> order and say in the kernel-doc that it is exact only if the urbs were
> submitted in array order. Would that be acceptable to you?

Yes.  But let's see what Oliver has to say.

Alan Stern
