Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201986;
	b=VomMK0uf5o3BjBG+lD/UEQQyh6xB6vN+H7KT44cRG3VMgMER2FkKnDbR29Oh9QzsL2B9
	 7W26xcA8K7x1bAK6fwlQ2b9xZKbuukr5j5PR2k7bnim9GZ2E/BzdIT3FgBJg0Qye/mhzy
	 PzFWWAx8L6dAM6i8PmFGjG6UYYC5l6s5FL9uP+r0+fB92/97rW3cu/uioYZ7GYrv61Tgp
	 qycnlr7S3IGFRslGYZ5otmTPgCz9PVTTQJmZK37tGhTe3+slZaY+TMs/2wpVMV1aiwNLH
	 kj6xtGXsT4bYcAJh0ZCCturX0WRv0IRTSQP3GDYjZLem/s+G6PwmyHRv6TzWfMj5O2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201986;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IFo09MlAR7zST9umdNisni+H7Rk18kh9+emweF0J1Aw=;
	b=Q4kU3y2+1qcrwyBe5hUH6+UMs0npJQ0Ak5o5yFWuVg2T5sk73uPbsTtZ7sH/HSXAACEr
	 59UTwZa82fAWqqVlLoARfOyxCJuTbpjShj0u28U/PuVJmdmzwicWloTfcbFMUNwLJclsz
	 T59wpEQF9RVFi67jkGwCHuyJ+d4/qrrmBqgAMcDbpu4voUcO5yWT6OGTw76CyhGpwxHx0
	 9nLFIgOFSta+R8DKkJLfmwa2jnPoZ38UlrOphsrvCez3Gp4B9hub6Sb65JcypNsG9/i0H
	 RasOIUteD+vpoJCHCMWgxMtxHiQ4TpPgkmCBlzIs5AoYICzQM1PTFCj95yw9A1UQHfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8uvsjYa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB111606A31A
	for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 12:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8uvsjYa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 250051F000D9;
	Fri, 25 Dec 2026 12:33:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798201986;
	bh=IFo09MlAR7zST9umdNisni+H7Rk18kh9+emweF0J1Aw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n8uvsjYaPvhCsEyNiLtX8Mr1p1bGCEHe+8neL9VkYfJMJRtWUUALMKe/mCn2riduD
	 BAJC7oyhKBvlYMifGwh9GcKYod+xC5pgQ44TT42yOHLvLD/Dr2REt20UZK4ymx24Dc
	 RIPRt7lLIY4EqbxJVfe+qhfSZp47cq9cXXGpYNasWHKlkr16efBQZMDqnKFNh5D+TU
	 yPWI7O9COKVi9wWNodWVDmtTDB6CS4YKyTXSObT6Bhhd1zyKEaqMzDhrp4EQygkKAh
	 ePB/jA7qNA0PiTRWFevRLZNqIuVsJSUHLcYENXOXloTv75WGJ4BclB8s2DcBW0YLfd
	 IflqFvt8NZvNg==
Message-ID: <sashiko-outbox-288228@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] usb: typec: hd3ss3220: put role switch on probe
 error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261225122617.918250-1-congnt264@gmail.com>
References: <20261225122617.918250-1-congnt264@gmail.com>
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
Date: Fri, 25 Dec 2026 12:33:05 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225122617.9182=
50-1-congnt264@gmail.com
