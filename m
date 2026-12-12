Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.103
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051046;
	b=tgcbB/viRfTCeNpwvM9t/FiNaVg/6XPjOhhTLbilM7r93UB0aB17lbDVHLKfQqisFcTj
	 54VDVRCpwAAx15H7/XEU0e9MF5r5uVTWx0uXnrA5mS+/NV3bx75mfEfRHBheYsUx8+bg+
	 pZ5RDJdrgc3y5K0X8uKi9nNcr0+Q1tep34/EHETgMHZ+5F+SY5crwDLMfelvkZMgUcTeS
	 672B3+Nq20/1ZlCsqQMiTCjo/3GEqYtcS/Z8XButweooz3iVjhvSimZEY3+mo4EYLOHu1
	 bTltJpCqa0ekCp8Z9+XfKhYCZB4IfggDd2FGmTjg81z1d+PxrsLDaw/bUWHM51QWhHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051046;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=fPlUdiYGDOWeDyIVGU+CYOx6rmKLLcIGSKEMM015hqg=;
	b=3T0wq0UzbwgXAjPeF1A3uyY8xgfu/f0RUyj3so0KMnJ7fRL3DlWZ2cOX957qskFF3BeD
	 wq76rbIl2Ln77oFx3Cto8ZYLW4NLs30WP5nJFoPWVdOOD9rn+fd94/Chu/n/hCrhZBOE6
	 ycGgJuUjOS1uhvvtH0dp3RoGHu+iRcOsJHR5t+u0Rw3rQUuf3LqqXu+UzD9IQeM1m0p7B
	 f/Dn8zYeETD8fExeoFAVNC50hw15NAqGE+vFGLJKBis/jKnQ+Ky9bRjcP3NjFeU0eDCx6
	 l6tJ9LK/BB92AqJQvlOmZxzI2Yj95oND1I5WfqbTNY3u4CQJL0EnUoFIcp2gVcvI6IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b="Rv/ab8Hv";
	arc=none smtp.remote-ip=79.135.106.103
Received: from mail-106103.protonmail.ch (mail-106103.protonmail.ch [79.135.106.103])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD244606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 04:50:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD244606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=Rv/ab8Hv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797051042; x=1797310242;
	bh=fPlUdiYGDOWeDyIVGU+CYOx6rmKLLcIGSKEMM015hqg=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Rv/ab8HvDTCt862aMSg+Y3Ms+yCfmXTd1iAdCNvu+65VTgNoms/8bsohkyYtRU/I8
	 ZAsnsK0sAFlM/nCZ4tXgyrQOoHOx1HCqqYl1AM6PB47ebRRzXR+WV50iFWkRGHpeAl
	 fjPEAHLVYUIWGhLjh/mVFWbLD4G9iddVxYb6DqVQGpFNtJrtBsclsdWl8SS8s2qVqs
	 MwosXeBhQyKzHt/dcnCl0995wtgyOqYZcqLIh+PKAAQcITHgCSerM/93411BhTiWfs
	 BAV1r49SyfsBt6MAfWa8X0UQOf97t/MiROLgPFqrNMZBeCx3eDCQu5Il47FOLSXIPy
	 wKVA6ztZLoCRw==
Date: Sat, 12 Dec 2026 04:50:37 +0000
To: Szuying Chen <Chloe_Chen@asmedia.com.tw>
From: bot-gn@proton.me
Cc: mika.westerberg@linux.intel.com, linux-usb@vger.kernel.org, westeri@kernel.org, andreas.noever@gmail.com, YehezkelShB@gmail.com, Richard_Hsu@asmedia.com.tw, Jesse1_Chang@asmedia.com.tw, Yd_Tseng@asmedia.com.tw
Subject: Re: thunderbolt: ASMedia ASM4242 nvm_active reads return data from offset/4
Message-ID: <ISa19CHjBUbeLNCoofXek7J91h6tV3i_P6CFhOqdXsDELwwFa5VAGwqcfItLZhpZFj51jSTmxATzE3KloMjfdDYqoiAcBUVlgba2vpQJhvg=@proton.me>
In-Reply-To: <20261211082727.6650-1-Chloe_Chen@asmedia.com.tw>
References: <20261211082727.6650-1-Chloe_Chen@asmedia.com.tw>
Feedback-ID: 216910033:user:proton
X-Pm-Message-ID: 3e74935fc93e0605b41c20a8fc6f51b37cc6dde4
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable


Hi Szuying,

Thank you for confirming both points.

Good to know that full-image updates are safe because the offset is
always 0.

Will you or Mika post the patch? I cannot send it myself, because I write f=
rom an anonymous address and cannot add a real-name
Signed-off-by. When a patch is posted, I will test it on this board (reads =
only: version, date and nvm_active contents against my saved backup) and re=
ply with a Tested-by.

Best regards,
Alex


Sent with Proton Mail secure email.

On Friday, December 11th, 2026 at 12:27 AM, Szuying Chen <Chloe_Chen@asmedi=
a.com.tw> wrote:

> Hi Alex,
>=20
> Thanks for the detailed note and for testing.
>=20
> > One detail for whoever writes the patch: on this ASM4242 (DID 0x2428) t=
he
> > version and date also sit at different places once the read uses byte
> > addressing. The current ASMEDIA_NVM_VERSION (0x28) and ASMEDIA_NVM_DATE
> > (0x1c) only return the right values today because the dword offset
> > (0x0a, 0x07) is treated as a byte offset. With byte addressing fixed,
> > ASM4242 needs byte offsets 0x0a and 0x07 there.
>=20
> You are right. Once the read path uses byte addressing, the version and d=
ate
> need the real offsets (0x0a and 0x07) instead of the pre-multiplied 0x28
> and 0x1c.
>=20
> > One more question: does the ASM4242 also use byte addressing for
> > NVM_SET_OFFSET (the NVM write path)? usb4_switch_nvm_set_offset() divid=
es
> > the address by 4 as well, so a firmware update from Linux could write t=
o
> > the wrong place. I have not tried any writes.
>=20
> ASM4242 also uses byte addressing for NVM_SET_OFFSET. In the
> current flow, the driver only sets the offset to 0, and the firmware
> advances the write position internally. With offset 0, full-image
> updates are unaffected. If a non-zero start offset is ever needed,
> NVM_SET_OFFSET would need the same ASM4242-specific handling
> (sw->config.device_id 0x2428 & 0x1428).
>=20
> > I am happy to test a patch on this board (ASRock X870E Taichi, ASM4242,
> > NVM 200011.250617, kernel 7.3).
>=20
> Thanks again for offering to test.
>=20
> Best regards,
> Szuying
>=20
> 
