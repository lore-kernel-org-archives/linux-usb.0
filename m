Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797067167;
	b=obz6FtXC7F7UGNkuOwMMYuuM5WZOoJPU7uDRgFyaAWOHneESs/1ec/5Mmg2n0+Y0J9LS
	 L2D2M9rLgE5j0LvuCJmajWenTx01hDgF4FXH6LnP6wOMnv3Kc42Hdym/02eZbzxcGSlL2
	 TrSbl1BFKl4MwrYIT5UfLTdePUTgznMOplRcxgkeMFhRN1gN+IvpKp8cUAimNHlzkZHFr
	 a1N7MBtDzddDtsp5Ft4vVWZhHbBxHkuAhWfbROmoVXpI3zeR1QqmD3TnWxWnaMymM9hpG
	 mZUj/kiGMkIC6ps44UNef54iHqzfwDQ/hEZDH+7Pw9+JXuGBcgT2YYxq7WODUYtAfUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797067167;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MGCAmBhxXuFSqZpikcA8kSeepP1NswfNKOu2SP41GxY=;
	b=lJqqoBodWVLe0BluYEefu9yoIKcPUKCAlF4tiWCXKIuKtCn7OZ8b4HiNQs/QiYxf1WJB
	 KFLmk8nfRLUNGq0yF5B41L3PlRwxOtzogJBytcsw56WNDYVZBFkPvi8Cel/rokFq3Mtvv
	 bLKaPLGA4McArpmFzFSp9SFfczt8YKw2BU4RTZe8o/28PEMr9u6N80tNvSJvTMpgBiVT3
	 seW3Amwg8Fsw00EzPQa3G24WrlRPjnSWet3cBIAx8oX+CpCi7m6s3z6nNUpPV0Ncv7xsd
	 8p+E3RngOxEWDe1SKWsPolJ+M9haJ8x0Jxlp+JIKQk4ibFtu2Aur/DJcH6r+7JIx1lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqrCfP75;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE16B606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 09:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqrCfP75
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FF6B1F00936;
	Sat, 12 Dec 2026 09:19:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797067167;
	bh=MGCAmBhxXuFSqZpikcA8kSeepP1NswfNKOu2SP41GxY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fqrCfP75GFJaHW2QeSOh+GAodXeoTk2CMIm/VktU13phvQZhWohTCcl6SDxCcCKHA
	 G2SoUan4GGZGPfTr9Lh6ssvxCsXydJq8zMTOkuttfWeTo9hPM5Crh4wq1B+6XRuhRX
	 mP5Asv2jFHdz15TEqyRMoHhaukGW7OPE2uG9Lbh/RWqiHTWCc8dqxLib8pBXiIYgHx
	 fqRrc6cUsYXX41TXoKBGwmo1pZ2Zcv8rZvv+V8p4Acd1P6bUSQgJieUr1kBstFHScX
	 j+PJdwBMHgVkA1sps5LyP9u9unsE18+7uWluT/i/2csohMnmu+sXybXEQCfCZAY9Pr
	 ArLMnumLcVyvA==
Message-ID: <sashiko-outbox-265265@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] usb-storage: add MAX_SECTORS_64 quirk for 14cd:1212
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xuntao Chi" <chotaotao1qaz2wsx@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261212091555.3560839-1-chotaotao1qaz2wsx@gmail.com>
References: <b090f730-655b-4496-a955-c537fd7f544a@rowland.harvard.edu>
 <20261212091555.3560839-1-chotaotao1qaz2wsx@gmail.com>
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
Date: Sat, 12 Dec 2026 09:19:26 +0000

> The 14cd:1212 microSD reader can return data from the wrong LBA when a
> READ(10) larger than 64 KiB is followed by a read starting 64 KiB beyond
> the previous read's end. The BOT command completes successfully, but the
> data begins at the previous read's end, 64 KiB before the requested LBA.
>=20
> Add US_FL_MAX_SECTORS_64 for bcdDevice 1.00. This limits requests to
> 64 sectors (32 KiB), below the large-read trigger.
>=20
> The problem was reproduced on three physically separate readers from
> two OEMs, on ARM64 and x86_64 hosts. Direct libusb BOT READ(10) tests
> reproduced it, while the same card and command sequence passed with a
> different reader.
>=20
> On an Amlogic G12A ARM64 host running 6.18.54,
> usb-storage.quirks=3D14cd:1212:m set max_hw_sectors_kb and max_sectors_kb
> to 32 without manual queue settings. Buffered and O_DIRECT reads of the
> previously affected files matched known-good hashes before. A SCSI trace
> sample confirmed that no READ(10) or WRITE(10) exceeded 64 sectors.
>=20
> Reported-by: Xuntao Chi <chotaotao1qaz2wsx@gmail.com>
> Closes: https://lore.kernel.org/linux-usb/34f2ac0a-04d0-41cf-a2a4-11a93c7=
c9b91@gmail.com/
> Link: https://lore.kernel.org/linux-usb/b090f730-655b-4496-a955-c537fd7f5=
44a@rowland.harvard.edu/
> Signed-off-by: Xuntao Chi <chotaotao1qaz2wsx@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212091555.3560=
839-1-chotaotao1qaz2wsx@gmail.com?part=3D1
