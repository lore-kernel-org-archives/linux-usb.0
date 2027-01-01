Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798772414;
	b=HtmOECom+EM6jPBi/jZnR7qASYAcUEs0ovBXIs0aGPLPbgMF3ttZXUwAd7gER+zpw6C9
	 Lv433RcS9PF5tS3u45FThZy1zneyscX22o+6TIZhJ0Wcy9fUevnHI2wQ0MB2lSlqo6+u6
	 YfjbeHpn2P3FGxpUSKJWh9VTHR1rvLCNk+GXwteoAQf5qPlxMNfOoYKsokJsxc+U24QRV
	 /jftKEivEMzT2OHWTCRDiax4CNwcMufyaTpkwjLfee0ts8yZrxMxnVCNGCePehrU6rlnl
	 KD4sAV+liEgKk3wf6DXMZDBM3BWE212WXoMjpkNFOzcI3Tly7jkBrnaIFuKk3MgYsZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798772414;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lvtdvShvCf0zUKHI2evuERAD9/dNPfst4D1PqcbMIwE=;
	b=TTcLb+lN1zZ7YQHy4yQ7Tz+krxJdMaQB5tZdBsMcnj0lCtH+g5H+LMXqXtqYunp3RPxq
	 uIfwPIULglwTxWOkoDNVte7q32FWiutACJFUo9Q7aQzh+fPR6Pqk6QV3WklQ73aQg+huk
	 PyUc6D6WirBdaGospZKjFNhiznaUSovdZvkrMCtAaxE0UxQBPIxYFwhzEehZJLbz8H7UL
	 +unpu2gDt82376+TaQge7su8BjNwWkX1EJTmlYRkDOm7EMlIyzduGqnROuUiaGPy5f+JJ
	 paA4tDmFG42HAnc/MFE3k56A2U7TycKekktxn6QU9WUFBYbniFAp56PXJzVVAWN9kxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jE+2AhrJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D51606A31F
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 03:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jE+2AhrJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 952721F000C4;
	Fri,  1 Jan 2027 03:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798772413;
	bh=lvtdvShvCf0zUKHI2evuERAD9/dNPfst4D1PqcbMIwE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jE+2AhrJVgiTSAhEQIrYX2XnIeDKBSCzEJVwxHT8VeAtDcfxGDGcTeaFbJMGh/2bp
	 xee82VgsfQWa3v+0utG4sZgj9edmt9l5BMIOop3k+kVRgldNV1JaeFJJq5LPEIURLp
	 epi7d7Z+wD8aMuA25vQUSdZuEgs0zq5D6EUG8S7MiTcFKp3uFYvl8t44rEOl3QFPK6
	 4JD1gXbTrNujDWMSbIq2A19uKavHIpPQfgHtyzffNELPPtZiaZ2pkhmr5Ywkdr1E4J
	 JCQTgms3vtR1CeucuRSWja0gMrCUoSoDDtJ2xXAEDs5l68tmrKKJFveJW76BhcU/vE
	 61/Sz+/CSZvxA==
Message-ID: <sashiko-outbox-294480@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: Heap out-of-bounds write in ene_ub6250 ms_card_init()
 boot-block scan
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Fisk" <lord.xidious@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <CAJiLh+2rTpDc_Ppry7uRDyrfgejttk7zU2pPCveRAr65O+_t9Q@mail.gmail.com>
References: <CAJiLh+2rTpDc_Ppry7uRDyrfgejttk7zU2pPCveRAr65O+_t9Q@mail.gmail.com>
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
Date: Fri, 01 Jan 2027 03:00:13 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] usb: storage: ene_ub6250: missing Signed-off-by trailer in
  commit message
- [Medium] usb: storage: ene_ub6250: logical map leak on new error path
  in ms_card_init()
- [Low] usb: storage: ene_ub6250: missing Fixes trailer in commit
  message
--

commit ea32c1bbd80388f48bf1e9592a6b499c6aa456c6
Author: David Fisk <lord.xidious@gmail.com>

> Heap out-of-bounds write in ene_ub6250 ms_card_init() boot-block scan
>
> Hello Alan,
>
> I found a heap out-of-bounds write in the ene_ub6250 USB Memory Stick
> driver and wanted to report it, with a fix attached.
>
> In ms_card_init(), the driver scans up to 12 physical blocks looking
> for one that matches a Memory Stick boot-block signature. Once it
> finds a match, it reads a separate field from that same page, the
> card's reported block count, and uses that count to size a small array
> it allocates right after. The problem is that the driver then goes
> back and writes into that array at the index where it found the match,
> without ever checking that the index is actually within the size it
> just allocated. A card can report a small block count while still
> placing a matching signature at a high scan index, so the write lands
> past the end of the array.
>
> I did not have real Memory Stick hardware to test this against, so I
> have not reproduced it on a physical device. Instead I pulled the
> exact logic for the functions involved out into a small standalone
> program, changed nothing about how they work, and fed it a fake card
> response with a small reported block count and a high match index.
> Running that under AddressSanitizer gives a clean, reproducible
> heap-buffer-overflow write every time, and a matching run with an
> in-bounds index does not crash, so it isn't a fluke of the test setup.
> That harness and its output are attached.
>
> I also checked the other place in this same file that writes into the
> same array, ms_lib_set_logicalblockmark(), and it already guards
> against exactly this by checking the index against the block count
> first. This looks like the one spot that write path doesn't reach.
>
> The fix is a small patch, attached, that adds the same bounds check
> right before the unguarded writes. It applies cleanly against the
> current tree and I built the file afterward with no new warnings.
>
> I also checked the four other fixes that went into this same file back
> in October, and none of them touch this part of the code, so I don't
> believe this overlaps with anything already in progress.
>
> Happy to answer any questions or provide more detail if it would help.
>
> Thank you,
> David Fisk

[Severity: High]
This patch is missing a Signed-off-by: trailer, which is required by
Documentation/process/submitting-patches.rst to certify the Developer's
Certificate of Origin.  It should include:

  Signed-off-by: David Fisk <lord.xidious@gmail.com>

[Severity: Low]
This fixes a pre-existing out-of-bounds write on info->MS_Lib.Phy2LogMap.
Should it include:

  Fixes: 33842cedfc33 ("Staging: Merge ENE UB6250 MS card codes from keucr =
to drivers/usb/storage/ene_ub6250.c")

> diff --git a/drivers/usb/storage/ene_ub6250.c b/drivers/usb/storage/ene_u=
b6250.c
> index 0da8b4b651fc5..ae5df2c041be5 100644
> --- a/drivers/usb/storage/ene_ub6250.c
> +++ b/drivers/usb/storage/ene_ub6250.c
> @@ -2052,6 +2052,21 @@ static int ms_card_init(struct us_data *us)
>  		goto exit;
>  	}
> =20
> +	/*
> +	 * btBlk1st/btBlk2nd are physical block indices found while scanning
> +	 * a device-supplied boot-block signature; info->MS_Lib.NumberOfPhyBlock
> +	 * (and the size of the Phy2LogMap allocation) comes from a different
> +	 * device-reported field (wBlockNumber) read from that same boot block.
> +	 * A malicious/malformed card can make these diverge, so bounds-check
> +	 * before writing into Phy2LogMap, exactly as ms_lib_set_logicalblockma=
rk()
> +	 * already does for every other write path to this array.
> +	 */
> +	if (btBlk1st >=3D info->MS_Lib.NumberOfPhyBlock ||
> +	    (btBlk2nd !=3D MS_LB_NOT_USED && btBlk2nd >=3D info->MS_Lib.NumberO=
fPhyBlock)) {
> +		result =3D MS_STATUS_ERROR;
> +		goto exit;
> +	}

[Severity: Medium]
Does this error path leak info->MS_Lib.Phy2LogMap and
info->MS_Lib.Log2PhyMap?

When ms_lib_process_bootblock() succeeds, it leaves both maps allocated
via ms_lib_alloc_logicalmap().  Jumping to exit here only frees
PageBuffer0 and PageBuffer1, and neither ene_ms_init() nor
ene_ub6250_info_destructor() frees the maps, so they are leaked if the
device is disconnected or switched to a non-MS card.  Calling
ms_lib_free_allocatedarea(us) on error would free the maps and clear the
partially initialized MS_Lib state.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CAJiLh+2rTpDc_Ppry7=
uRDyrfgejttk7zU2pPCveRAr65O+_t9Q@mail.gmail.com?part=3D1
