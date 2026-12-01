Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796093461;
	b=iowju7qo1AFE3Ue3kPDzmzhLvuTny310j5ZSKJCHJqQTh2htS7wGvywr8AbrPmpDkDpo
	 HQE/jlxLnY7LT/X8WFWamWpXt8azLWsZIX2p6GCX6n5SrezqBwtRxfy/CSmx6A4nhJ0WI
	 FFklghPKM7J40HI+FKbJwJE95sSTC3eIv4IerZHVO274OSVzqX1KQspGgLgIg7O46rSn5
	 ztd5K33/ElPVpadqYnL4RWrtSJ3ihCZXQKX/ZVyQ5hSbkw1776ZJtB3v8x0rN0aICfQ/T
	 IpH0lptVM5ARrR9nLzLxwqR79lZxSOjTYwuBsq/5g4LxQVEa2CxZkFpCuxleihnNK3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796093461;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=C1ShPaPNanoi5cVCa1iwEFeARvZZEvBbJIEemsZ8k6M=;
	b=U/tmYyFM/AysoUjCrm3YHBTW3+VZbLKk/d1x0CURlxzh+zXakhHG7sIb4+P5Y0Nsl4qe
	 gdplXO+EpURTGAedvVwQ1qQ0b7Dgjz9bVE2de2pppBpc098cFrHRCqHKRwbRHcl4Scvbu
	 NlE148zzIzRcqRuTGPlpryJW2SauPg9jsm9aWLxwM04o2H+p40Co3zLfpwTHuHsE6zsNu
	 ZV/WU+QtI3vuYx+paSgRbN7bq3+nd7BQtT3Qs7iO4PHtOENPn5qGJnH+ypROaueBxYddn
	 e31OgFPLHSoUNMtGA+6qDzFnlZ3abR6Il/IJ9i6trpFthRiXy9wYcSxXBAcr/QZQnOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1uVkk6J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE10606A31A
	for <linux-usb@vger.kernel.org>; Tue,  1 Dec 2026 02:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1uVkk6J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFB0B1F00898;
	Tue,  1 Dec 2026 02:51:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796093460;
	bh=C1ShPaPNanoi5cVCa1iwEFeARvZZEvBbJIEemsZ8k6M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J1uVkk6Ju0hul85LcNoUgZPT4Qj115eABgJNODOH0Ohn9/t8euyUIdKIQaFjlRV9d
	 56HMuhb3+zlrEyHSIcUpJrdnxgFAXzwHA0YFTOEDNhl8bFaOZ5YHPmHELtqQw1GgLr
	 y7+T5ucW7LCV7xmd/l1rhWMeUM96LzT8Eh5bcec8WP9Uw61nVzpPeYYXspFMBK7CFo
	 zAb9jmGZAZo3Ea44YG3wpkxVeUcjRv0FYR5aIX3Djqt4ip5TWZBU/sydHGhL0EmWqU
	 v2XZcUDn7ujARgRWzg5aV2zghJL/JhbgDkypMt6YCSCZm1Y012nZEXOIXD2djz3O3j
	 6fNXXePXTno1w==
Message-ID: <sashiko-outbox-242395@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 0/2] usb: gadget: u_ether: fix out-of-bounds read in
 get_ether_addr
Reply-To: sashiko-reviews@lists.linux.dev
To: "Liu Chao" <liuc63@xiaopeng.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261201024415.3340593-1-liuc63@xiaopeng.com>
References: <20261201024415.3340593-1-liuc63@xiaopeng.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 02:51:00 +0000
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201024415.3340=
593-1-liuc63@xiaopeng.com
