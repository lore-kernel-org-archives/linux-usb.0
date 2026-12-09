Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796801066;
	b=utXphJOHva02s8P+N4AM0eS/yqZ9leESiC80WdfoXjcQbY68LayHVhJTSB/lTOMIPq1e
	 DsObYvfon0zgwhuuPxSgXi3XStfqRRFcvMipbbAsGRNJMwXkq1nlAta3e27IvWoAYRgo7
	 CN78uFl0UqfGHuW0hPxDdF5h1YAI4QXTQEgelX6YErxxrnMHK9n/dunJZsdUZ8ad6o3iU
	 TppWGqCIxZiI/aRROBDGsMN+czW6BdgKvD8VkfaPfs0CqIMrwT46l1ZySgAsTa1fjd+tx
	 HCyo5TPCaRqHl3jNXaqEWciK5jOW95UaTJTgMlfP2LEbRh26KZAhD11CVPUoGPdd3PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796801066;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tPyDkzmQC3IIazwmULDryvL4+lM9VOPaHbEze2rDiY0=;
	b=THPiQFzJMyE/8/bgI8g8JcssRGnNvqisAZAjAeWS+7/HaGteD4FomrUNOh20eaNM81OL
	 PGS3SzCuUc8x72hirk9oOvd9o0F6LRHtq2tDtrbgRKKW6RSSJW4ThGvcQdxULpsYGJiA3
	 uM2Ujv7+BEcfhMcTYiz0GHVYaO9pRSj/eDPI9V4TR6vvJ+eOEorgTgn27++gepvbPADXg
	 CYDFACpR1VomPa626+aB4JFW0cmja3mqgtmsDhmxCdFuGp54OWSg37a5laoAPty1qk1Gx
	 YH1xnAZyE1emTGK7Ef24W80jsxa8uFyqZdKlIK67UO0BwKyaUu2v0i8WEfrso/EXYiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bv4KePwH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F2C3606A686
	for <linux-usb@vger.kernel.org>; Wed,  9 Dec 2026 07:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bv4KePwH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 174F91F0092B;
	Wed,  9 Dec 2026 07:24:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796801066;
	bh=tPyDkzmQC3IIazwmULDryvL4+lM9VOPaHbEze2rDiY0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bv4KePwHW+CGwFVNsRjkXP5m6/09ll+vyi3nyYFcRmnifO4J5BocFvqH+AUr/3vIF
	 RcP9UvGdvUg8fotIh+uxntTmMWFULwt6Imh7u9WwYlS9703Q1FUIoc48RCk+oGwh4w
	 E6Zl9nnj/ABUOFSY6/8U3tR31mHtrm+EoLOwAG6e2TqxAPJr4Ck3+n7bZdgopfap7v
	 Hb630EEYLm6ILYTVY8UaWzSeDsbKljlpJfZFS9CQpbzRDnBm4DbILVUAVXwiAeZvfq
	 6g2gEFUDMwmIbLoTS5yV350krYooGRq1eLiP/UJA4bb+V/SnrsMeVud4Vvt39YRDuh
	 NFx29G+UG0rNw==
Message-ID: <sashiko-outbox-258230@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v11 00/12] r8152: refactor and extend
 RTL8157/8159 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chih Kai Hsu" <hsu.chih.kai@realtek.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208072343.2411-1-nic_swsd@realtek.com>
References: <20261208072343.2411-1-nic_swsd@realtek.com>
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
Date: Wed, 09 Dec 2026 07:24:25 +0000

Sashiko has finished reviewing this 12-patch series:

- Patches 1-4 and 6-10: no issues found.
- Patch 5 ("r8152: split r8156_init by generation and factor out..."): 1
  potential issue (1 Medium)
- Patch 11 ("r8152: add TGPHY register access for RTL8157 and RTL..."):
  3 potential issues (3 Medium)
- Patch 12 ("r8152: enable UPS for RTL8157 and RTL8159 QFN68"): 5
  potential issues (4 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 5, 11,
and 12.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208072343.2411=
-1-nic_swsd@realtek.com
