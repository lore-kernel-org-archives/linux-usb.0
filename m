Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441822;
	b=F5GvB1IQQa6o/97X82xs+7bJSR7TBa/ALEznryo7VNu2bO62TlHgEOq5itlmQr+Yg5rj
	 pdyIp8ZwNqTwzY8ybYIGPe1DXbik+h7xDwKE5LzXTKYKFtsnYVVh9NvFMsX+33HFFOelQ
	 7jH92UteKQpjMlYQEqKLpcuKfzR8BxeSHPNcvSydZu5d11ukOmXqBofQ+/aP8vfJpkXuN
	 2l9mHy19PNb1D1rCKtDJs7hnd55/Yw3hOCMypBP0sAeJg466FPyIPKWdeiu503RaxfQ9O
	 Xv/BVV8pg0dIFqWourHfyoM1BTGvJ4atC+H2cXb3bUok3LxYQLRbETvU9kCx4p82dhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441822;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aWxtuwDx5U7xUEwwk6njaaleA1F3xnlaWQhJyecHskQ=;
	b=DlFBolXP+n8ax59gVIEHZ4QMIqwclFV697KNoCbO0m3R34GErqmL8dcGYnORcWKCXKNk
	 r+IV/50CDwPBEBAmU0yh0d6KTP/umSURXiSfqY9rNI7p0t0i7/gXcQUZFYdqesDMQDvvk
	 OPn8JosOnn5QBrCL9dEZL3mN8o2XIzc1/tdOc7oUhGZ7SKVR2HUVISDa+n6J4Alu10QfD
	 b2KETgf1dxn2P+gIa/KcJZSaLK7sCWyUoJQVfRADYf0gr1oA+SOQJe5uMZCysXE0ZfhHU
	 d7ZG+S+fq0oHYaGEiuhigKpTEYPBXCLQFGuxfSkIBK/+GfHWaWQxEYbDmFH2AgxKz/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=owtY1hnI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D823606A331
	for <linux-usb@vger.kernel.org>; Wed, 16 Dec 2026 17:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=owtY1hnI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE2321F01565;
	Wed, 16 Dec 2026 17:23:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797441821;
	bh=aWxtuwDx5U7xUEwwk6njaaleA1F3xnlaWQhJyecHskQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=owtY1hnI5ibDZ4wCtRXWcKYiTtAG0rif2Se8DWa2yN/BMdgYp1P3MMvYICs7rwkZW
	 RrchH5sa7BaFxACqPEYxsa9CyseZ7/7A6IuujQwGLqugLexUin+Fu86zujOIEcBPly
	 379t4ReHO/ZbKVsQZfouF5dV5aAKWODWRfsFsMJv4luMvveDPxmrHopLSwIsQ9TEYM
	 Ef/oM1lQiHjr153ql7orYxtH3EU/H9EBkaSsa7W6AR5dRTwu6C8vDkixLDrVHExmDM
	 ErqoCJhSRbkZZPBMKA5wXw+GB+pKWnKckhwFbqV4QgzOyHn5hUhGweFu3LPFv3Q+fI
	 kCBdVKzA9IMMw==
Message-ID: <sashiko-outbox-273595@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 00/19] USB and other fixes from device trust series
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leon Romanovsky" <leon@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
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
Date: Wed, 16 Dec 2026 17:23:41 +0000

Sashiko has finished reviewing this 19-patch series:

- Patches 3, 5, 8, 9, 13-15, and 17-19: no issues found.
- Patch 1 ("wifi: mac80211_hwsim: lock device for manual driver..."): 1
  potential issue (1 Low)
- Patch 2 ("Bluetooth: btusb: Fix MediaTek ISO claim locking"): 1
  potential issue (1 Medium)
- Patch 4 ("USB: serial: Register USB drivers with their owning..."): 1
  potential issue (1 Low)
- Patch 6 ("USB: Reject usbfs connect requests for unregistered..."): 1
  potential issue (1 Low)
- Patch 7 ("USB: Release interface claims according to binding s..."): 1
  potential issue (1 Low)
- Patch 10 ("USB: Pin modules for unregistered interface claims"): 1
  potential issue (1 Medium)
- Patch 11 ("USB: Add helpers to release unpublished interface cl..."):
  2 potential issues (2 Low)
- Patch 12 ("USB: Unwind interface claims after registration or b..."):
  1 potential issue (1 Medium)
- Patch 16 ("driver core: Add a compatibility API for manual driv..."):
  5 potential issues (1 High, 4 Medium)

Detailed reviews have been sent as separate replies to patches 1, 2, 4,
6, 7, 10-12, and 16.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-usb-fixes-=
v2-0-a9e33604eecc@nvidia.com
