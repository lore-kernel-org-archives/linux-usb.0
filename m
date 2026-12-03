Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327798;
	b=YFhRX4vIzHf3e3aSVFcXcW4DLFR997E1gc1Zf4/9p5mtkPLj2OmKosTmgCTR6vCyOMNg
	 UGEMakJBHVou2e2lEWi5bBT9lG2NcHJT9NzV8jS1SKb02YGP1bbBcyfbnQ9Evs+J4tazr
	 aV7eQi35ejDdasfHJpzdrb7XwIbk5zaznfhCJzasHd3FBtSnpfC/iwUJrHvzDYWxGcpVb
	 UdFDhbB7g3bximEvumKIMh08w2AAenB8fwy1Nqe0Sn7fICN/29sTrx0R5dtGHqTirUn/+
	 y7yScgxsuOpxJdgfj2/xngNES5dQ2GovJ6015Tq9YXlreMZF0TC93M3ryhQulcwbrFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327798;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=G8Fp6xFlt2LgH4bo2Q1V6k3dUzeh/PnrrsPwOkaoBsA=;
	b=IZyQFW8+6rwDH7qN2L426yHxv+2QWDW3w0U7ifRBucjyfqECVeh4ItkdC9CvKnyuL5fW
	 ehaLtERvbxrs1V8lMnetqR40UpRvla/dXyc9wrN8kJY+BPFz1dskvS5VgEL6DKRMxgodL
	 kNAo/2197zQEeunUHgC7qafgU7RgnLS8qwNlndUga8eSWl10QpPy/HU+endtGGbYdC67e
	 Z/jzVgGNToLiTYApdCZk4N1bMNWgrjA0uNlM0MzOMdoWtFX+1BwTtH+uJfZP0PAF5GoJD
	 pKHlPyzUjuCIy2KgcbRn0l17Zjdq1DGaTyjVezBd3znEWZrnbVC5XUVdgrfJ0U4vATQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HdTvQTut;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB17606A33F
	for <linux-usb@vger.kernel.org>; Thu,  3 Dec 2026 19:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HdTvQTut
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF6501F00931;
	Thu,  3 Dec 2026 19:56:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327798;
	bh=G8Fp6xFlt2LgH4bo2Q1V6k3dUzeh/PnrrsPwOkaoBsA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HdTvQTutKQpz/yZMXKz6/NjT9QWLK83RcVWDd7HZTVW+e8+/VKGDGXBrk1dMMVw01
	 CyYcF4kTsWmmZa7XV0W1JgKVlpO6FFuXXClL2g3/sa87zuWZ/btTrAxWxnwqlnOtr4
	 54BdUJatJtCZNJ22I2kG3yTiaVSJxrMKXXWfTH0c9Ut1YQhv2G7JlsljUJSOIkVff9
	 W1HCg09qVnZgovR8pXPkZgr7kzVB7Q14meSIqNBAFAnDuoVe8lVK/U2B4+toX1Pdvd
	 qNs61zdDeoWrvCHzFkbITF/r5i/0jUbE8OCvFwTrAr/9fCfr6TuvHKsDSnu9kttgL6
	 C1slW3Ohfg1sQ==
Message-ID: <sashiko-outbox-248575@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/4] usb: gadget: f_uac1/f_uac2: fix descriptor leaks
 and NULL deref with multiple instances
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Thakran" <vineet789thakran@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261203193217.465889-1-vineet789thakran@gmail.com>
References: <20261203193217.465889-1-vineet789thakran@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 19:56:37 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("usb: gadget: f_uac2: fix feature unit descriptor leak"): 1
  potential issue (1 Medium)
- Patch 4 ("usb: gadget: f_uac1: fix feature unit and AC header..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203193217.4658=
89-1-vineet789thakran@gmail.com
