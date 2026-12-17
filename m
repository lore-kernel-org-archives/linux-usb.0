Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496340;
	b=tWpGecoANmjXenThCou1UOwSRN/Orm887VWqpduJNTXDhoh0ZFRbwCKSOqwJm0dBRrNr
	 KlNAgMLxHrmqw4Cc5MwJWsZxA+jWutEwcQPAPt5UvTJcCL+oSs9x16vKOfnTgVdD6ROH5
	 OHG6JstCE14vHFlqVn8l9nrPhIGm0ZdbR8R00P1TUysjfvj3+qPkw+CEsrmboy8kgvvFM
	 /8yF0Tjd+5tv3bLZLVqphXhljwnaxBYu+A+Lnh3sR/XYSnJajq+bjYaZxJLK0NWKlqvyC
	 8Hlmw8yEAD2JPwYf2AUG+8fE83lOMcgvMTf6N+baLPwOnva2ge9yweVnPjs/4fF/KVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496340;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i6jLgxRi9uEitmYvu1EaxWiO1cCa5dfSgxRdBKeB8jE=;
	b=O9KTSPA8++TATyJPgJ03k1uA2ro34JwQp1UERYpyhPUXtpIDs8ODw1Uvm9DKyD+AwMy3
	 N8Qy4h9a9W1fCftOz6asjddQcphy/ZbQbeurEZBiecLWHnXXzb6MgfzowFOt1lwsPOQSE
	 L3brM/D9C2TZAmle80ZuGN60xMNhqymkgBtxv0hHDgwChSS4uHp6u9Wp0OH87b4nAnOLD
	 VnXvnSSk7zzSELLrF2/ILpWzIPLTJARsfcZeMDiQxsqFBmAn+5ZIt07iEamEkj+DNnS6l
	 AeYJcveEulQrTIiYL7OsLdcRsDbQUYKTXGWnZMyJUHJRDaU4ZpBrIJ6HrgHgVpDmnfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l977RCYQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF43E606A329
	for <linux-usb@vger.kernel.org>; Thu, 17 Dec 2026 08:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l977RCYQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D8DD1F00936;
	Thu, 17 Dec 2026 08:32:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797496340;
	bh=i6jLgxRi9uEitmYvu1EaxWiO1cCa5dfSgxRdBKeB8jE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=l977RCYQ9PfE4Nt/0B0H8EsRkO5vGAFSpO5v1g8trJV+oSojZdXRRZvS2aSX1PMkF
	 ZO5uu8lDdZL0O+GsD5IIVEBVRKapAfMSeZPSTrW/7k4bMJeuCPyp2CnkhgYNHQt+ku
	 aql0kLyoCC8lkyYeB50Yse8XP75xo+bujJgJ+zQ50phrkR55tuSWsPvW3VtAwwL1Zm
	 gi/MLWvVQdSC2aq58lRJdMz4mIr7YvJzUlSBcCPuW7qCco+RnaPELQxdzwzqu3CMSg
	 GN4ZXnxerGcjsbAknWOjfuLdI7yI4GzO7D38bDpD42e1dsiTRiuhVwtawtIfdRQtnv
	 9kWlDgRoGWacQ==
Message-ID: <sashiko-outbox-274781@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] usb: support the Xiaomi Elish onboard keyboard
 MCU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jianfeng Liu" <liujianfeng1994@gmail.com>, linux-usb@vger.kernel.org
In-Reply-To: <20261217082218.451648-1-liujianfeng1994@gmail.com>
References: <20261217082218.451648-1-liujianfeng1994@gmail.com>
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
Date: Thu, 17 Dec 2026 08:32:19 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217082218.4516=
48-1-liujianfeng1994@gmail.com
