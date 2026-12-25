Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798163770;
	b=FZKqy5IIdYdY2hwHyvBtvxmufe5+utEAc/jjJkF3+mLzBQVd6pCw1XP55lgVpOJo3+AC
	 5dipikGlLf1vtjgn20mI/hyP3SZ4yFWKzkcsi8vtMxwZMV4arHapn9BLDSD+juDmPhKFE
	 k6IBBHT/gHlBrRE0x2HdjnR6y2qB1MWO78gjORnM7XgqeFqpFsi7vGmLCG2GB3NqYrdVZ
	 icsgq/D3+utjcs13U/1l+5VpO21t3fvG+48WzP5YD9g+rInKivgAfcME3w9aPJ+aCETT9
	 gJisEPOke0LZ5nAJ/JksEcvqMahaiVXngs3H13Hdsw5/glHSUo3BDqRc0nUv/d5zakA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798163770;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FSIIdRgXhLMoVHgtcKMr+lKImeAsiT8ljWzdSrIZxcE=;
	b=oL5jVU+S6OEqTg64qvIp7sgVp/dkipOppMf+wGjgh8SxuDlq7aRGI/X2y4UbGVXfXie/
	 DDAhRDgNZxfaJ3I6A7CqT3O86H2W6j98B+cQW5mVlALC4lJu2BLJ5z+u2phu/+MljpBQ0
	 TRVWpOfN0tKC/5lY5CHiJ3ZpFNFrXmOh8hVeoW6TOu4NgFBN4dDWQR4tCzEcteE1KwEvj
	 SW6fOXPR40n7+bhE8qMMAv0sCXMMoVbr/EHMm7dgdpZDA5cbCjJ8WX7f1aRQn7PngHUIg
	 /BskVmvdr+tULeKFzDlePn+uzKAP1GDnILL5jr/DknqMppq3+xP+d0tpti3IFUznFWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZH2IQjd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC45606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 01:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZH2IQjd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6ACF1F000D9;
	Fri, 25 Dec 2026 01:56:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798163770;
	bh=FSIIdRgXhLMoVHgtcKMr+lKImeAsiT8ljWzdSrIZxcE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fZH2IQjdyoGhLQqBONJNO9567MzPfhIB0bq4KElNotyJki/FpeC92TuYsEitfso/O
	 MEyTJyI7QGS3M88ymcuXHfHChlWHiJ9jbGEmu3SEEobMhEF8hoL8Rc8KsfKwAtxA2i
	 3MHbd2hrMiN8uEgQkjdHJNqUDodLFvf6UXI9RDG2GBWa0gFQHeRakk4nLajk1kjuMq
	 pSxmLYxgpMvsEuQGAh+oavMWShwjBh3bUzUYUum7QO5RWMNKbSp1fwiP0Md6V8sml8
	 pKYM4bKy3w2UmM20gtmPGQhAOOqRJjge5PGI7Yuszs8HynmZ31zXRLKwVAnxZdxxUf
	 QA6rxf9UybQ7Q==
Message-ID: <sashiko-outbox-287839@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 0/5] usb: gadget: gadgetfs: fix ep0 request lifetime
 and control races
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jing Lin" <kayano050408@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261225-gadgetfs-ep0-v12-0-91590e57938d@gmail.com>
References: <20261225-gadgetfs-ep0-v12-0-91590e57938d@gmail.com>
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
Date: Fri, 25 Dec 2026 01:56:09 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 4 and 5: no issues found.
- Patch 1 ("usb: gadget: gadgetfs: fix ep0 request lifetime on u..."): 3
  potential issues (1 High, 2 Medium)
- Patch 2 ("usb: gadget: gadgetfs: fix ep0 setup_abort tracking..."): 3
  potential issues (3 Medium)
- Patch 3 ("usb: gadget: gadgetfs: NAK new setups while ep0 buff..."): 5
  potential issues (1 High, 3 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1-3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-gadgetfs-e=
p0-v12-0-91590e57938d@gmail.com
