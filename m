Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798247504;
	b=woVbVvW25Q/ApNgHfz9h9MQp1NaU0aSVqCdUpdEbII+TPROaevJ773FiHZ2meiptTDjJ
	 o4kVzMoGrLZ0/gTfUa306+nqMHccR2T1RrFjrgxpyD5BnbZZlScZW/KnFtMFBaUHqvu2J
	 AB1JdHEQCSxLbqFMFwLzr+/f9CGFciP6zVglpb5FLuXwVgZUejfnQcBBj/ddDNAhWZsGw
	 LNpgDvdq3Pq41ArqoESMHQmjC/c1ZlgQXvAAPviVQ/cUNLklaJptJ41+bcZ8gCyaV8Bhq
	 8M9+dUwAQgOBDE5Qpyi+BO+OHEaZgV15uz+Ft3PlrhruHgWl0KKLW4jAs3NYtN0KFJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798247504;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3vVh/OJeIEwA1b+C8aiPGe4AWQm3MAzh6SGKIaCYNoA=;
	b=0IkRy8RXgcjqcmpeGb8AEkAmVsNLiW90h/nvs9JoWchwvOKabo13PfkRk5T1hFxAmgnI
	 pqW4QzI3Xe4fdiNCFf8lVAdl+IOAwrcE9WlZSCap27mqEbeEQmFii/R/xtdc/vVKJIZft
	 NcwH2ydxN1cZqUUeKn6CksLE4cii296Rq812Hz5c+Od0RcPH8gZMT44jVa8NkGDiVh+Bb
	 69IgTlL0iJaJQyX0n8vj9BN3SJQ9DSrs4KOGwExOAVgLVlKLqm2eVrwqTlqqF+MtcknvX
	 PNIHDOYub7uv/V0ryMvsNIy/9LytAZsdWKCWdornDd9cdcc5O9mNuQ4m6ADY+MimX2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0SfWshA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF4C606A320
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 01:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0SfWshA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B31D51F000DB;
	Sat, 26 Dec 2026 01:11:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798247503;
	bh=3vVh/OJeIEwA1b+C8aiPGe4AWQm3MAzh6SGKIaCYNoA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H0SfWshAJkxNtiHWsbPWcTlheQm214cqV1KN0nh8g5crjsVwkmJdMjWo+UBevELi2
	 L5DV/xp9bVDB6MXIl+CMvOwsLNGzaspVtplgjSg66SszISV9X5VeQrc9sOvKO68yhJ
	 6gsWWKNsVI2HQ/637nuoKkxOchIOvyR3g7nQuL9RerZh5TAVpvJKgaFfteUje6DzRB
	 yV3Y48dkw7G23LAUlIBiK4ctCrOKZzGJb8RYaROTdTcdBuLDkIBQC7M2Em2y8eSG5y
	 m7hls90lSJeonhPYPkbyPpbXkqf59h8ZIhvQC99Njy+VUw1GWgq7iIBNJMInsjanua
	 MLD0KXt/PTwqA==
Message-ID: <sashiko-outbox-288582@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/4] usb: gadget: f_printer: fix the requests lost
 when the interface goes away
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zein" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <1798246576.2665-1-zeroxjacks@gmail.com>
References: <1798246576.2665-1-zeroxjacks@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 01:11:43 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 2 and 3: no issues found.
- Patch 1 ("usb: gadget: f_printer: keep the io requests reachab..."): 4
  potential issues (4 Medium)
- Patch 4 ("usb: gadget: f_printer: report the disconnect to pol..."): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 1 and 4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798246576.2665-1-z=
eroxjacks@gmail.com
