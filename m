Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796558030;
	b=SRxfhNzAGBcGqIE15JM86gnCudfeDBq+gYGXqH/cvouyf58ZjuV7t3T42F5Em6ToNbO5
	 Fs0zwUI6Sh+1mbcOO8AuABZMTAS7JSdzdcTgwXaD3dKy6PMdVlRT9VfizDFathVTUplK+
	 xFDyQ+F/922yzFgF7h4AinQMFwpIsFUso/BWF+87b84cUB68bRQtUaSWclcO1tQZbM5ip
	 4I7IShhzl4HSZN8lKl+EZXnCnpHqqzy9kBDwiWL+Ao1a9r73ohGi1o0xI5jgxsL8UDGcR
	 Y2Pmv+LeYgRfU7B+aTfJRbkZatIBkCZrb/gFvmMrR4gJoFyG0FUI8GD8jWRnXGjhp4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796558030;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=orm+g7fqB/fIl2ebbOxu+lZk2ypWcciRFmuxxLamN1I=;
	b=dTevOsnoWTy+SxoCXHlvhbFo4ONLQppWZGs9vytMLIJjkgxhekRrCwBF5b7/cABFhQpa
	 zV0D8uRueS59lpcP8c2BlEuYSACvBbnBHA/kQjRq/5aiBh/UFnELtngB6k4u40FG4TeEq
	 Ne/Wffn9x1YN0XDUcuCEld3VtlsdJkK/HLM/SF06B8te+Nce7vGd2vQIJlC58ytPsNPkD
	 Hdd54lgoZAN+08UhnzbfsqYahrWxw58/rXJWPYx7iwlSaMWnDvGXcWpKXWJ8c3CrINXnK
	 NS2h4/7x46QEOFA9LGnueQhi0h6Uj70ii7FCb4U1hbruz1rF1JMUTkU4VGGc0grhlgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2JcTOrT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569BA606A31F
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 11:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2JcTOrT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC4F51F0093B;
	Sun,  6 Dec 2026 11:53:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796558030;
	bh=orm+g7fqB/fIl2ebbOxu+lZk2ypWcciRFmuxxLamN1I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g2JcTOrT6IE/6USV8pu1hT/PGjSPB/4oURz4tT08XvqaI8nkIfeLSOWaBHAUN7wGK
	 TxNp/CiVlX/oaK2EramjguJ15Z7TPl0FnB3sYgFzEjMqPS/sUbNmkL9qmuQC8EU1aC
	 ukWtVIlRqKEJ4sDewQc5n8b/FbDokrVHEjCfNHAS627GlVU6KCSMgnUsL9W/ev4pgU
	 RYqxAF8ZK56Aey928akogNJRSz3JcAFAzcGsmVN6Xtws7EkNtiqd2z7CFD9+Q97aAE
	 J8EXwyM/AsAalQB2WMuIZEAVWTVQyW0GaWMz9ey0dno2Zg0fCd1NtJ12fUcjN9LSDn
	 4Jjo6TntiDnRQ==
Message-ID: <sashiko-outbox-252394@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/6] usb: gadget: f_uac1/f_uac2: fix descriptor
 leaks, NULL deref and bind race with multiple instances
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Thakran" <vineet789thakran@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261206113255.91550-1-vineet789thakran@gmail.com>
References: <20261206113255.91550-1-vineet789thakran@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 11:53:49 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 6-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206113255.9155=
0-1-vineet789thakran@gmail.com
