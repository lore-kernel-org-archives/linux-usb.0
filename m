Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959857;
	b=2bkH6b1XsjL/9XaQ67AaXNEWGxGkaXzXn5GZ1BUfq34j15NeuclEgiFVIaRsv9iayrSa
	 ep/Qec6/53xlC3tKg7JAjv+dhYfV16TSHqkKxUTxik9CbSvrYeKWCKXL7qTb39lsRlKIM
	 TruAWM+de3/wItCgyuavvitijU3dMdm1MlU12bFYmrl5sZqYUYFPF0xNDKUpli/Gw+ifo
	 9k/TAxNh5WYJa4+luDOcLieUsRBdBERGW/QErZYIoD0oL32ysCbIDnvhDcSlsISqbtIk5
	 VwpAvSKxqoKSnRmKfOI4Rg3Bz1HypE0SIn5yac4HID4XLjL8Iwmg4/GGZGU9oy3sKdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959857;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RyLyWCMaxW3rvwup/kj0IcVT+Zymgu5RG1oGCM4l630=;
	b=rRXN83YwF4y6NPWdkUERrw3bfCaf/e7pzJYEAkkFUoo375wRhXNwm1VQhCI8wjE4qdR9
	 +w6hBiDIU2vmiZUGDeDaLem2YP5ARktL3Y4D7okh364O2SC6NPDpONIW2ZXK0mxYD989R
	 xccVNqEXnipFTHgB9RMkCwoLwgKcJ/hybTQZjRKvoyPwZZOhBCo5XWyWxdUikFLVwU1TZ
	 cQSSr8O2TJgwbAAwnCFSAtc09+BIMt+KjWrFgRLhK1dHg0pZkFREIYsbLIWRrvpRi6jEK
	 kn5YbJ2LwTJPdysMbB5OmkK+eJL/1nUtvOuqNjdw8ykSaWL7tDHzo8oartAvgdboRYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzlK3gm0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC952606A32F
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 03:30:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PzlK3gm0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A823B1F0093B;
	Fri, 11 Dec 2026 03:30:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796959857;
	bh=RyLyWCMaxW3rvwup/kj0IcVT+Zymgu5RG1oGCM4l630=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PzlK3gm0vig45mfLp/qY5UVKk1NMvQ6/akCIT/2E0E8D1Scb3/D3TB1AOG0mpngVc
	 eleWYKAnIj4ewBUldDTNAVBFZ9Hf3HhORAqOAJPQcPXNm293nzVSJ95ZeRtm45XMR4
	 1VvxTXiADIz6K64z26QxbVxVWnpWynv1opPpcpfik/qfwwprTSE3FFeNroy0ISydZc
	 Kivvpkf8MfphPVFbtRG27ncnsaKifNnRMTWbtfGtRVgg/7EBn9ZQlojtd7WsVpXk/7
	 TIfORDmVNPUzTkFu7KHXFmJlupk6BUXt3YtqlsWAm/MFLSVoORVKRI/kCVabmzg55d
	 B8wU4Cbnn+N9g==
Message-ID: <sashiko-outbox-262517@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/9] MSI Claw suspend, resume and ROM commit fixes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
References: <20261211030844.1379480-1-derekjohn.clark@gmail.com>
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
Date: Fri, 11 Dec 2026 03:30:57 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1, 3, and 8: no issues found.
- Patch 2 ("HID: hid-msi: Add a commit attribute for MCU settings"): 1
  potential issue (1 Low)
- Patch 4 ("HID: hid-msi: Keep RGB state in driver memory"): 3 potential
  issues (2 Medium, 1 Low)
- Patch 5 ("HID: hid-msi: Re-init on reset during resume"): 4 potential
  issues (2 Medium, 2 Low)
- Patch 6 ("HID: hid-msi: Drain in-flight MCU traffic before sus..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 7 ("HID: hid-msi: Defer RGB updates while the MCU is sus..."): 6
  potential issues (4 Medium, 2 Low)
- Patch 9 ("Docs/ABI: Add sysfs entries for hid-msi"): 4 potential
  issues (4 Low)

Detailed reviews have been sent as separate replies to patches 2, 4-7,
and 9.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211030844.1379=
480-1-derekjohn.clark@gmail.com
