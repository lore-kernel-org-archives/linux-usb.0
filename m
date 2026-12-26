Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798309513;
	b=VremMLYIoq8Ols6K1wkxnAe/lU7ZbbD2kQz2bzYwVEOamIQGAUT/VyVB8Dmo3HbG5sK3
	 35qmTEYQKFbE9BMTK6kIivvqj2RhB6jCjOwRjyNsfRMmWGIBa9oXqzoZsDPEYuRgdSmpx
	 NXuFZIwOb0Gz3IuuIDGHywWErnVQ7BtcUa9I3Lt6mPGQnclsgLlH9Glhgxq4Pa0uA9E3o
	 RslsSXWc9VKPrDX/dFJAw87ecdVbLRS6z+Zp8FdXrz1GVTeycyI4eQvrJg5wg9GV8EU7d
	 kUyFKPm0KLAga2leuW+gNnCLOlxX9XXi0Nq6MlhHsKle8RlpGBBRAiTqE913N6PIwrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309513;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l5dQ89EP0ISiXTPecJh2coxx6lAGERrm91Ir537PouI=;
	b=sC1D2TDfXTmu8bsT/fsLRwZbLMENxDTeHPTAXwxexkHhMRhkpQZ4C+JsDpYbd/ZUxpjn
	 PdsEvbAUoIkmB7PZ641v45LJ94LjKpZZZAzNhsy2JyrGWf1+kDX4WYgPJQePRWQ/9f/Ry
	 0bQIX8L1aEJPCggqAuFfO//dtFHkI7KsOboLpfzm+PiBQ7t2TYlVihevlWYBziOl6zQc2
	 2mw2RREREC6vvn26pKrAapYimbj2nPesan9Q5TVx/JEQredQq3KB+bJ+0D8PxQCxiAzbl
	 FCLxGfmdszYxO+8QR9EMwT82bI/ibF1nW517V06bWAG6fzSwFSJhXBKLFPUCiUHmEzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jdpn9Wgs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB9C606A31A
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 18:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jdpn9Wgs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC1F41F000D9;
	Sat, 26 Dec 2026 18:25:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798309512;
	bh=l5dQ89EP0ISiXTPecJh2coxx6lAGERrm91Ir537PouI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Jdpn9WgsxQsC8QVrpOneeWdgiKHROQHsm2F6xdN3vpl3p0vfEBvuG477p9fnbCTGt
	 g26/lzY0KAs+tLlD7ebCTN7yYQBMPeI+NhiCWUzJaT8u9kZ8jCMdyDN/h5aM/2ORhb
	 S6uvTGiKMsTNwofDICzI0WMtEvZUmJL8LTo+k2lSzFFYP+p1XLc/ifK/AsH03krD+M
	 eO4Edk5tK3HnToCwq0uxNY1KTJIkSX0oqn64AAJ6MuGqO2P1K7FXOCm3llEsC+I8s7
	 jOR9ds0VvCkHr63HSq5jcsT2tK5uS0V1DeXJjSt9iuo24+rMwS4Bn+E36QzViulkPi
	 IjcI7l2BW7TdA==
Message-ID: <sashiko-outbox-289166@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 0/4] usb: gadget: f_printer: fix the requests lost
 when the interface goes away
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ibrahim Zein" <zeroxjacks@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <1798308650.3353-0-cover@gmail.com>
References: <1798308650.3353-0-cover@gmail.com>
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
Date: Sat, 26 Dec 2026 18:25:12 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 2-4: no issues found.
- Patch 1 ("usb: gadget: f_printer: keep the io requests reachab..."): 4
  potential issues (3 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/1798308650.3353-0-c=
over@gmail.com
