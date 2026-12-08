Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796746192;
	b=lCHRAYiHZH0+iDXWp+TU5613w6lTb+8ETpahBgFPF3qPC8eqP3xo3/KFRjjAnz+6Ksnz
	 ci/gk70r39Zfv2xpLVPTiLz9XcGF6fsaQKh6dd8Y+hNe7sv9uXJvSq4jVV/B0q1mbA5OG
	 TJnoGIibSTD8qMHUZTEaIeJIDf6mE3SafsnpQoiB7QW2ib6wwgOMkOz3c8JoJu9jOxOq+
	 COvjOvrVyRAFQ8S33p7Pu7TXRRyc1Nyd556x2yY7rT0Z9VuI72cyI3aN88AYwoaRDfOYi
	 CFXd0Js/WJv3WCDn0nEoz38goOpqjVZujrPs4M2FKlaNX/Z4UyXEAtagmp/2oVRGrzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Xj/Exhv6wktTIANjynKtcydx1yX4Z6YZAYIb+J0oYu8=;
	b=F+qBUZYQThq1QHCurq0mmDTgG5odpwVBpbguwOW0dbqJVfby6QhT7VKunXJqMdrw4xSX
	 uJ/Be9fR9w6jmOTlRyC6titJ/rz4YNGmUBnIA23Qh6u+HxLzM3rXtt7HZfphAW4mLN+ig
	 dNyjYe/5z+ADpc8DvPdrsCxGewRdLdL2+emZn+gv2+L9a1yFr9i9F7czQcDDCGjcLqozt
	 P1umO5KnVIJHgUc07k+utWF2jXFXo8UUaxGxE5gExJzZC5xBnGByeCwuyw1S1cqahe9oj
	 NaPEcRCSN6eUKQ+tcGYlhwXmCJfiB2PMUtMHG/0NYQWWjG5cyRv/9E6xoZdeYZ/j+Gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XEy5LpbP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0215606A339
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 16:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0215606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XEy5LpbP
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-9495d543b91so1879985a.0
        for <linux-usb@vger.kernel.org>; Tue, 08 Dec 2026 08:09:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796746190; cv=none;
        d=google.com; s=arc-20260327;
        b=r+/S1q8K9bM4oeQtdro90u4AL98NiHOPbf8jADmgRYmhFGBUTTRQBg0fXDaJOy/oGY
         dqEDKrgEnoMKEW4qTFtqBZiST5tAWgizKTl+itONNJiYu9z84sgxKlCUFuuHM9Pj3q5p
         ixDsbV92CrWVN8HqHb2mFaFhe3JOGk6/wd55xInCW6indo6Gq5xxYLWIOvSXIQTJHvyJ
         vAxPuNz5cZbY+v9FGTpI4EZDWZfqYYwqMOIDjDXnk01vfShqigSbrijxAOWPoeExbhho
         AMmfWLatJ/415nds8PxtAMCF37OxfpcD+HH47U+4Q/4T0EDxAZgoa7MJGr0dCS0LQX49
         V+tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Xj/Exhv6wktTIANjynKtcydx1yX4Z6YZAYIb+J0oYu8=;
        fh=0A2LCZzQPZs+Zjoxt2dkkIbKOJSRVIijaTSq5glsKIA=;
        b=VS3OlO/MAT3xluSd3QXnP66c0RvVs8ee7qKbYooSwf09MJ9xVjsI2P79OjsTe1+C3H
         U3uvWs7HhTZ3R9/6/snNZMNim8KL0S8X8jdi2sPHADpeiMnMglAjZj9r26Md5PoNG3ta
         Ow2W6k0nxK0kW3vvF5V82h/bonIOoke+gPTpRhN3EX0EhDFSn0ZxVShNWhSuo1d+O3NO
         1IyGfrhtOCWmbdBMENe0/ada2fSKEPJvrmjOFXRcXZjb/ezPKk2E8OujMYYzOybn4Hk+
         E3nt6hvQLk/idJe4dpA4TQeTTWt87XDG3FkcXT/Hjcg9yLj2Vv+Gks+FQomj+/b/ipAM
         AaBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796746190; x=1797350990; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xj/Exhv6wktTIANjynKtcydx1yX4Z6YZAYIb+J0oYu8=;
        b=XEy5LpbPRJ1vPWL/iw/N4UQZwL+e4X2fn1DtWsJWhEcpCaWw2oVCf93RowwlYmEjpT
         8q+BaPCn44Pg1L/mrNXugbNEhSLLBZdA8H2l6BCtbFsswsjSndCh8XmwVrmDmwfAy2Tv
         IABCJUy0ceEltNs0+nVHmlLoUYq7uHDTWHTNx/Xa2ZlBSBzh2SYKoklzuGWBwhPYqZax
         RIlVo+zNvwyiGaiAqluMO/wH/VimI7Odi+/g8vwsdJm4QmpEdHnSG/vY9xhDkGkfk5k4
         akqs7kTkxqe2DxcvDvNhNrmvISa45H6UWQLSbma6kwCFcTgrzBOmOVogcu2eTmg3kMUA
         FgsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796746190; x=1797350990;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Xj/Exhv6wktTIANjynKtcydx1yX4Z6YZAYIb+J0oYu8=;
        b=AgUAH3iJi3EFUsySaEbIabTyX8nQgUz/BjwbDbwixUffcYaYRRJ41erY3VDKFyZ7G4
         DyudPuKUYrED76ru3C9Miz+dJxXGXT62ABv3MD9LdUCc0kV0LBm7B+QAEyYhG3c/TVEI
         FFcpNX7Q/1sWFQBl9UidxtNTWIov0JftmnUTe2h87lWDtRrr5aZj80mQsQFY9JraPixV
         he56TLXBuMwypw1Xdi1j0JLD34ok26ZoGMpJVQ2b4VikPej9tGrkWRvKnC+sJ9KKuARo
         Sw6aDplIXgtBMDuLw4h5I2RN98gKUKFf7wdMLiQttjBJHSsH3rPvkMnNBHjMbjrEfhmi
         HKEg==
X-Forwarded-Encrypted: i=1; AL+hErEZTgBNs20Kz8PVdIBduz81NX2t6GT3Cu/CpAfJt0qClEFmsZCDX1HTn6sx/tGDw/naU6YwFvZ+Mo0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cmocEUeSysRFZi+A0jZjiTpDRr7+e42TvPDSQbojunpXHUr7p
	HJ+lyiQyQ6jmDCrqyJOlr588tNgXEzc1S+Pl5ArX1dGlbFAYljMH6YT0jlvelyEFHuMyqKdF5U9
	8UmhINWD5/wK1W1hI5F/+LUjJNYLJkug=
X-Gm-Gg: AZFdTZewy5OlO1ssl/tiDQmj3m12rJRnPSP2GABeB7+JSEk/3MpdnYbItMOxfL6x7v2
	IqnKWNdGVufDq+WZrQJUvsEBQCEt5Gai2+/Gry9b5Z4MPsxO5FkGbhApsYWA3qR/iU6CIUd9U85
	4G4RMRT7S8giyXfwzJ8VXcqwYvOOtHNdqpFiQ4TExnaWNkcV41QQo2MYfwlDodIQQa7lC53Ew7f
	y6MDfDWkgmHriqZRjyW+RJ1VWGFdh7IZ9cVEGfR9U/XoO0uMnrqhf0aaL3UJXXvpux8LFxxOl4Q
	nRIPOeWq2SJghuXEaLzxL3fKQBzlY43N9fJc1fw0JY97Dw325QXAi9F5XOGu4L3F4hVgvsyPIBe
	TZgZDSneN5e6IorPWdqlsFpfj7COrt8U9cvAz9j0ee66kKIISy1tGjyZk7NhlWRwhXoEW3cKWAr
	9wZxl8DMgHmai5dFoB18aksAtxZTHmnED6pwcBYE3MN0Ff/Yqi6Tew6H86kawWkqMCtxbkp8sgC
	BxGcTLhsF9K61FyZksospe7G4Eni2VKhlVdbg==
X-Received: by 2002:a05:620a:2952:b0:93f:102:566 with SMTP id
 af79cd13be357-94a82df4176mr2169048885a.67.1796746190468; Tue, 08 Dec 2026
 08:09:50 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206001844.14858-1-ms1qaz@gmail.com> <20261206001844.14858-3-ms1qaz@gmail.com>
 <sashiko-outbox-252017@kernel.org> <CAJVRaEWCRE61RkOX+7=7xh4mycf3Ai+g07LBeLHCuvqUMyvyow@mail.gmail.com>
 <e6c831b7-f297-4548-bdec-8771a97d173f@suse.com> <CAJVRaEXnCNJB5ngR-bPP1bSAOHWKQ=ca-waCTWjU0c46EUjyzg@mail.gmail.com>
 <b732ea2b-bcb8-4c69-b325-1474a1cc745a@suse.com>
In-Reply-To: <b732ea2b-bcb8-4c69-b325-1474a1cc745a@suse.com>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Tue, 8 Dec 2026 17:09:39 +0100
X-Gm-Features: Aa3M54rYhWYrsUKpVY6zi-BkOt9a0aeUz4kitySF99Wwm27V7r5FnaAC6foLB9k
Message-ID: <CAJVRaEW_JUwc3zWtLVaQURfkeagy0h3J0+0byUuGR21QrFaLvQ@mail.gmail.com>
Subject: Re: [PATCH 2/2] USB: serial: ch341: use more read urbs
To: Oliver Neukum <oneukum@suse.com>
Cc: sashiko-reviews@lists.linux.dev, linux-usb@vger.kernel.org, 
	Johan Hovold <johan@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 08.12.26 12:08, Oliver Neukum wrote:
> please do the full conversion of both drivers at once. It will show the benefit
> of centralization in the logs.

Done in v3. Patch 2 converts cdc-acm, which spends 2.0 ms instead of
17.0 ms stopping its urbs when an ESP32-C3's port is closed on OHCI:
https://lore.kernel.org/all/20261208160626.17200-1-ms1qaz@gmail.com/

Mateusz
