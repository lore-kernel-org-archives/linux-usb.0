Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850172;
	b=Lz8lL+m4vcnaBoGKO+ZbPP/Iz9JOyHz+8DkiDi0TfGX2wNKSBJE6cIcWig6YSRXq0rRU
	 e/xvTEgxsKfyw1uvBMRjxqvHM5Y9UYKd+sG9un0rnHxE8fJd6qDl1lGDWC1Lwzd29DA96
	 7wnQebpsxTidFNiViWZqZkyyx+2CFCl+v+SxS4/fSwNIqRmdH9r4EwKS70SM0hkDxRL3k
	 Dz0FZ1eCEsoAgmo9v4pWtQO+lt0SoS0AJO1oLxLwVW8375RixyfRvW1H8NaeR7Fylsags
	 e1NCyaV7vEAwcCN9BZ4Z8M4wGzLt7ftZ6/U+7+kvTUuaXXhh5ZLtzRnzXNamXUZWAiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850172;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kVnosmFDDNsLjp9Z0gYKVgxOBedu9C1GHD/MK0gsihk=;
	b=FVymmRxcmQ+GtXirlHxZD5z9cwJLOCTttD6Xu1LW2JhixlhNy/KAcosguYaTGxpb92b9
	 nT6TkBApeAjBdeb1Gryt/wqJ1TpkchFWTfHK4bBuhMmk0+DLWGowvGR769Ymv8A26JHj1
	 G0mQgqEq47xHP64hrBB78uwGgQZFoPi1xNYAmzJa4GYPXHSs3CSROas7bCtFD3i6MblNS
	 BcwFuvBkDRZgElz8ipVLxjKCvlwwIQYXixt7UIsfUhkdhkzA+Jy8U325475t8kiYww0u2
	 jJnSCRLcoFdzf41taL+yramBTeJr725P/Q31BDuKYbU0O2iCk3kunF9znaLmdzsO+0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIg5yb5s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8849D606A685
	for <linux-usb@vger.kernel.org>; Mon, 21 Dec 2026 10:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KIg5yb5s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 524461F000E7;
	Mon, 21 Dec 2026 10:49:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797850172;
	bh=kVnosmFDDNsLjp9Z0gYKVgxOBedu9C1GHD/MK0gsihk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KIg5yb5s7WibOCp6byKCJVPnfL+qqy6ZarbmDj2q4V9/380s/i9VXOIVV7zW5qQf3
	 c1OuSFYcztFyCqryNW85D3caa9NRYE930Q0lqQSbMlyp/aJAioZmgxUr3bnI1fc2Ls
	 E4F9GolAkR+FmnUjtcfL0bHS5fPeVcGq2sI7eMAqGkJCSczf2QwAMkOaUriMuRPLGK
	 VKCtTgq9G2GnFRtpU7bQxJ7Ix1H4E+1FTvLbkp6wK7MBAQrKJCmCidGUxDbcTHbmzk
	 pzaEliHRgPBkng1GKfgNlF41XsX7UCfZmtp4ZU57g/TXTRkHhUhuDUsvu5Zhmz0tA+
	 MGciJcxEjdS8g==
Message-ID: <sashiko-outbox-281503@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] usb: storage: Ignore UAS for Initio INIC-3639
 (13fd:3961)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hafidh Musyafa" <j5musyaf@gmail.com>
Cc: linux-usb@vger.kernel.org
In-Reply-To: <20261221104316.7654-1-j5musyaf@gmail.com>
References: <20261221104316.7654-1-j5musyaf@gmail.com>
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
Date: Mon, 21 Dec 2026 10:49:31 +0000

> The Initio INIC-3639 USB 3.0 to SATA bridge (13fd:3961, bcdDevice 2.00)
> does not work reliably with the uas driver when used with an ADATA
> SU900 SSD (SM2258 controller). Plain READ(10) commands time out and the
> host is reset; during early boot the partitions cannot be read and the
> root filesystem is not found:
>=20
>   sd 0:0:0:0: [sda] tag#13 uas_eh_abort_handler 0 uas-tag 1 inflight: CMD=
 IN
>   sd 0:0:0:0: [sda] tag#13 CDB: Read(10) 28 00 00 00 00 00 00 00 01 00
>   scsi host0: uas_eh_host_reset_handler start
>   usb 2-1: reset SuperSpeed USB device number 2 using xhci_hcd
>   scsi host0: uas_eh_host_reset_handler success
>   sd 0:0:0:0: [sda] tag#5 uas_eh_abort_handler 0 uas-tag 1 inflight: CMD =
IN
>   sd 0:0:0:0: [sda] tag#5 CDB: Read(10) 28 00 00 00 00 01 00 00 07 00
>=20
> Booting with usb-storage.quirks=3D13fd:3961:t (US_FL_NO_ATA_1X) alone is
> not enough, the same aborts and resets still occur. Since even a single
> sector READ(10) of LBA 0 times out, the UAS quirks that only filter
> specific commands do not help here. With usb-storage.quirks=3D13fd:3961:u
> the device binds to usb-storage and works without errors. A different
> SSD (PNY) worked in the same enclosure, so the failure may depend on the
> attached drive.
>=20
> Add an unusual_uas entry with US_FL_IGNORE_UAS, limited to the tested
> bcdDevice 2.00.
>=20
> Cc: stable@vger.kernel.org
> Signed-off-by: Hafidh Musyafa <j5musyaf@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221104316.7654=
-1-j5musyaf@gmail.com?part=3D1
