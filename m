Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749274;
	b=rNozFcHXDyhnYYieIcXIGM1sHXNSQmV00fzgPAiEJPIvzgT8fT97JIqvHZUHSkpKiS8G
	 bA2FACZD+fzg2GQc/mvCWNFKAvu4SpEY0IBH53OZ4zuhvzetjmy3cmcP8YkxAfWWE/BCG
	 +jUGFb4pyMP4FYz/VyeswNCa+Ch36fKBBeOe9+WvAUDQ+0OZQSOvYE1AsODXU9zTxkv6q
	 vydwbDV++zp5xbcjxcfde5HQIdkvzX5lSi/KZRaZsQhP+N2BIqVYoLuNdxO0Lyqg+nZZp
	 6AORVwR/8jfKpMd7sbyAwkLC8RKBwwKHJi7yUYaj+rqfAKyitCvro4r4FBEKBNv22ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749274;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=38S7y2qzu/grvpEa6mbkRzrQFywXzhnSBtYcMgiiRWw=;
	b=L3/J7RCLqFMpR95w6jU1rOgoFycy/c1ed/7Mt2W1434jZq0lMa4wH9uY14KnmEXMZu2I
	 9CMJPz/DFm9ZU5BaZLgEC0kfSY2J8pfPz6g/DYpgtk5LR+Zx10nX3S0yDpgU1zz1XyGc4
	 cXoo+jcuLA39IDCraxRp7l3bZ2oeFRhYB2UVwlBlrkywqzrZvT0dIadqtuwnQ0hUQNfFL
	 ALLGSq6vgZh3AyWy1w0xtNaQGzt8KBkEjhEm8/MBdsDmY8vqQf6W5Y6bT4Qk5Aua+wpwf
	 p3NmRrO/n1GUV3k5HdeCz7HwUUzr3sQ1CesFIPapvrE5kJ12I5hXw3uoF6pzkO0Tq5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOaxnIyx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB624606A68F
	for <linux-usb@vger.kernel.org>; Tue,  8 Dec 2026 17:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOaxnIyx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76F3F1F00A04;
	Tue,  8 Dec 2026 17:01:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749274;
	bh=38S7y2qzu/grvpEa6mbkRzrQFywXzhnSBtYcMgiiRWw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AOaxnIyxiQ7Xn/sZlq/gmpICxnP4Zd69XKJZ0AgpgnYKdL93+k0rqJzViALA8TnZF
	 FOiLm8GyFgH2HbcHY9c4VEDjKI7Z/siMt55vajyzxWVm+0VThqhLeBeVafziiXfNI7
	 9MjOMsUJSTJxcqgJrP0vfqAAvyJOMeWRn4YVMzJJG8mTd1nnQww4BrlF3WxunH6Bc9
	 pUx7zi6jcJdq/yy8ZfqN66u1DY0JSqHkXktYZCAVDdrNy7YCV34AqUp/EEWyOB5i2k
	 lH9V4DW6PVgHHpgbFhB3ReQ55hfL7sl/C4JOnaMRD9kBJaXyd6OrLkVH/YKwkwYbIs
	 Ge1N3H+U2mJJQ==
Message-ID: <sashiko-outbox-257126@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/19] USB and other fixes from device trust series
Reply-To: sashiko-reviews@lists.linux.dev
To: "Leon Romanovsky" <leon@kernel.org>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261208-usb-fixes-v1-0-61674379a6f3@nvidia.com>
References: <20261208-usb-fixes-v1-0-61674379a6f3@nvidia.com>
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
Date: Tue, 08 Dec 2026 17:01:14 +0000

Sashiko has finished reviewing this 19-patch series:

- Patches 1, 3, 5, 8-10, 13-15, and 17-19: no issues found.
- Patch 2 ("Bluetooth: btusb: Fix MediaTek ISO claim locking"): 1
  potential issue (1 Medium)
- Patch 4 ("USB: serial: Register USB drivers with their owning..."): 1
  potential issue (1 Low)
- Patch 6 ("USB: Reject usbfs connect requests for unregistered..."): 1
  potential issue (1 Low)
- Patch 7 ("USB: Release interface claims according to binding s..."): 1
  potential issue (1 Low)
- Patch 11 ("USB: Add helpers to release unpublished interface cl..."):
  2 potential issues (2 Low)
- Patch 12 ("USB: Unwind interface claims after registration or b..."):
  1 potential issue (1 Medium)
- Patch 16 ("driver core: Add a compatibility API for manual driv..."):
  3 potential issues (1 High, 2 Medium)

Detailed reviews have been sent as separate replies to patches 2, 4, 6,
7, 11, 12, and 16.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-usb-fixes-=
v1-0-61674379a6f3@nvidia.com
