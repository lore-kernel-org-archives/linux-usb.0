Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658730;
	b=00Hr1c1y2kZvxwWLHTdkftrslrLYuXd9IJRkIAuYNUkFWzQFmMNqT3yIRL3q4bQ6rOPp
	 4UY53FjW3rBSYNHFWus7QXBw4fYykBMk+0U/H60M+15g9OslyhXw2sC/OH+voFRk1hGzG
	 ukR3+9bo3V3a0rqjAXnycPFMeESg3Kn+nVuE26KD5YuMBZPpRw1OSMJgGJA0V6ORLgAij
	 FmkugMAG0NK/HupntQATN1LnVjyIKWpLObokcbBZGphFFd40O1e6Barr1s7Qbz+8ucy7Z
	 yNaQ8f+Wp2dXUlmErBC6tpqM9kQzIYVYfgQorc1DSyQieIyAL1Xo+zCmIqdj87pUh5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658730;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EmN7I9Lp/hzt1Biy7ZAVrQeejCcggZC2BO2mCKQeG3s=;
	b=sWpQW2XAMbRaQCi5ktlXhnH6rGZYm0UXP5MzZOJWhklJkC2V+MM77BHp2HlZd/8XSeiu
	 nLCeRjyWWq4Sk6SPdjVg/hiHvFSdW/nCoj/j2Ab4BTDo0ssLgaKeCQ2yvcFGB1WV4l+pF
	 kj9OBUIdneIkv2qDsJOQmldelpOXeREi6CIWmRBagZCQOFlZzqp/HBls2XA2KYreIt8xB
	 s1I9l/ghEyPVJ0/prw593q6ikc1RzJG5z5BwgaF/H908NesAgEo+atOZnuDx4oYzt86XU
	 Coa3oCB90zTf5Ngz+QXvLOHv7K39Btz+Wsr2wNqgOtsixOWny+x+ShO1YLALW1BQpxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MweGn4Tr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA5D606A339
	for <linux-usb@vger.kernel.org>; Sat, 19 Dec 2026 05:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MweGn4Tr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D901E1F000D9;
	Sat, 19 Dec 2026 05:38:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797658730;
	bh=EmN7I9Lp/hzt1Biy7ZAVrQeejCcggZC2BO2mCKQeG3s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MweGn4Tr2JIIEud/wEPef8wemlWTImay2RbDZegPgOvFimPa/qVR6daFtHZUzPGWH
	 KGLct6xVGHoAfTy6ih0EK4trJdiQXy3u/OQKmZm6Dg8GoJk96QEx5Pd427uBmEo4DC
	 4bC3c8/VGBTd72Lv3Y17P1nrH+RzGgIX80Fr5QW4BHv2sKQ3LzNySPL1Y387UM9Isk
	 HAY1Y7QMzGNQHmgY8RrBQvxO/6IC/b3HHQ0ZIvDTXb+1yrjz2Gom1WTyLEQanEBNm4
	 9mXwePdW0wN6/W4WiDtSGoycIZL9f0lQvQ3LBKmU2apuwu2qw94B5up/08Pyyn4TVH
	 FiE5exK3Vu6Qg==
Message-ID: <sashiko-outbox-279059@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v12 00/12] r8152: refactor and extend
 RTL8157/8159 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chih Kai Hsu" <hsu.chih.kai@realtek.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261218053749.45769-1-nic_swsd@realtek.com>
References: <20261218053749.45769-1-nic_swsd@realtek.com>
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
Date: Sat, 19 Dec 2026 05:38:49 +0000

Sashiko has finished reviewing this 12-patch series:

- Patches 1-3 and 6-10: no issues found.
- Patch 4 ("r8152: fix flow control for RTL8156/RTL8156B/RTL8157..."): 1
  potential issue (1 Low)
- Patch 5 ("r8152: split r8156_init by generation and factor out..."): 1
  potential issue (1 Medium)
- Patch 11 ("r8152: add TGPHY register access for RTL8157 and RTL..."):
  2 potential issues (2 Medium)
- Patch 12 ("r8152: enable UPS for RTL8157 and RTL8159 QFN68"): 7
  potential issues (4 Medium, 3 Low)

Detailed reviews have been sent as separate replies to patches 4, 5, 11,
and 12.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218053749.4576=
9-1-nic_swsd@realtek.com
