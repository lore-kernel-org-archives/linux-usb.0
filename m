Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536298;
	b=qjPXfBquELpRSKuIAZ+yHSvi930oUwHDXgEUefW84LIpGBaHnWRwQyqVPp7BwBM2nIL5
	 kTWCp0lktMCFQ7xWHfANIss7Gj8KS//h8TAUhmbc/kK//dOvisPjon5C/SNZGKOaxQanH
	 uJ9BnyaujVu8kf9eiGQruRtSNRjD3sYTSkYT9XcMp7oHT+YBtAn0xcKWvcs1dKMFgeFm/
	 C/DI+8LOPJ/u8zatR92BxVoYMKAnyLbIHgb08q7X700OKzpasPleZWzo8500sf1MugdK2
	 zGOoaVGvN5tu3nIwbItUDAxh60rZ/1Juk8zl5xj8Tm7wwPBF4yJCnyhOsGTP/apdatQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536298;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LtbzTeICdf+YZmGKUsRuApiewzdd9QX8PH3Myz392M4=;
	b=bo6D7n1AEk153GhVtFlp08R6tm0v6RhDkyvrTNEDjOloV/LikdiYH2ohDbSn9WMzBidv
	 lj87D9yxJhD8iXKvAGrvISvMhAY2i+atW8U/kcp5DmMrxsHy1YdmYvWN/Uu0KYqr8OZFu
	 ptcToWC/IUWjb0NLs9GH5gWpwC7oQv9u2vVhvMKidL3FqmCrdMrv2aAiO5KCzlJ9+ket2
	 jP0q9997z7sF+7/pflXuqBu/d/D4kfzMq5J+ae75EkbulpkndRpsGfO9K6tHUoyYo4bXv
	 p4pSLMR/wSSDJ728Tv17gvJnB/Og6uX0VQcX5nH/h/AgQzc5THjxBJfEYTByfnzVlXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlWPQlo8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578AB606A31D;
	Thu, 17 Dec 2026 19:38:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YlWPQlo8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFF691F000D9;
	Thu, 17 Dec 2026 19:38:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797536298;
	bh=LtbzTeICdf+YZmGKUsRuApiewzdd9QX8PH3Myz392M4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YlWPQlo8ZXlwQiRU4100I/BpvA8B2LVOYTf3XRcxvV9uF95nlMf929vcFh2yL8eFz
	 ffO5alYrXafOn+rl+WxAej7wFwmYgciZiyHbRQkQZb4Q5gy1I7DKPuDt74hjCTN2GZ
	 bowYlYK4BpWTGD8CqUNS1lJ1eKJQhpLEQVeXKBgxdBtgr/35QWYjY9+0p7mXfAUhSy
	 vq8Glppdd4xpLG6VQOS9VnhBwqfEQpDcWyfa+y5SipjmMrracH4Dv22lhOUJSh8yX0
	 vGYXj/o07+QqMA3Z2lEEuvJjALAl7bbq1+JN9Eg9xmSj73v0C4/dOxvFaidyoHcZDw
	 8B6ZBM7e5pRMg==
Message-ID: <sashiko-outbox-276058@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] usb: xhci: avoid unnecessary ERDP register read
 when clearing EHB
Reply-To: sashiko-reviews@lists.linux.dev
To: "Herman Semenoff" <germanaizek0@gmail.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217193026.24565-2-GermanAizek@yandex.ru>
References: <20261217193026.24565-1-GermanAizek@yandex.ru>
 <20261217193026.24565-2-GermanAizek@yandex.ru>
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
Date: Thu, 17 Dec 2026 19:38:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] usb: xhci: Author and Signed-off-by email addresses do not
  match
--

commit fdcf3aa32da0c82ff0338835be5ef91d9738f878
Author: Herman Semenoff <germanaizek0@gmail.com>

> usb: xhci: avoid unnecessary ERDP register read when clearing EHB
>
> In xhci_update_erst_dequeue(), xhci_read_64(&ir->ir_set->erst_dequeue)
> is currently performed unconditionally at function entry. However, when
> clear_ehb is true, the early-return check ((temp_64 & ERST_PTR_MASK) =3D=
=3D
> (deq & ERST_PTR_MASK) && !clear_ehb) can never trigger and temp_64 is
> immediately overwritten before writing ERDP.
>
> Skip reading ERDP when clear_ehb is true, avoiding two redundant
> uncached MMIO reads on every xHCI interrupt handler exit.
>
> Measured on a Xiaomi Mi Router 3G v1 (MediaTek MT7621, MIPS 1004Kc)
> with a 64 GB USB 3.1 flash drive (SuperSpeed BOT) on top of
> imod-interval-ns=3D0 (with 6.6.119 xhci-hcd/xhci-mtk-hcd):
>   - Raw sequential read (256 MiB, bs=3D1M): 107.07 -> 111.87 MB/s
>   - Direct file read (64 MiB, bs=3D64k):    92.21 -> 98.13 MB/s
>   - Direct file read (16 MiB, bs=3D4k):     12.51 -> 13.39 MB/s
>   - Direct file write (64 MiB, bs=3D64k):   17.52 -> 18.54 MB/s
>
> Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>

[Severity: High]
The Author email address (germanaizek0@gmail.com) does not match the
Signed-off-by email address (GermanAizek@yandex.ru), which triggers a
checkpatch.pl warning and fails kernel patch submission checks.  Should
the Author header or Signed-off-by trailer be updated so both match?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217193026.2456=
5-1-GermanAizek@yandex.ru?part=3D1
