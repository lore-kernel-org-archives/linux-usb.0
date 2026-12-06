Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577799;
	b=r/9BovIeny6OXXJ1UgafMFDd4MCfOYx6ZbNjBms1Yxm+nhiUR6/P/sLl97YUev2aMmFU
	 NYQuKhJ1X9kLgHaT8yesbBY0pYkMtEm2ZU7vXEwmhyLy8ZOVEUWehnabcLCURmUf8DQCu
	 /+9EOjtPACXgePUGyvXhv1gGooP8VnsYRTCgprpU6U/ovvYTViq+Fe03QtkkmOnkcnJzu
	 N60YuRiP+S9aNd/ApnZpKSyNEUlSox7UsrSufywdkM3TTM9vOnPeT+SL8LA4OAYg1ZQnF
	 OTPTPP46txkk56ZS2CrI24avvAY88/Yr8c0T/K5r0sFaGlQN7OvhbEVOxFOYAql7hrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577799;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=c7qMbeI1Zsfa96Ohk4O6ohTjDBNeWtKxvhFYJNCy6SI=;
	b=uK1PmLanOnpzHJTpd9J8e2d+At9Jqps+p+D/ej72YnPVGqKwxUuXN0pwNchSniGgklOH
	 LKthDpY57+fD55O/u+eL434zPcJuMWp2CtdBPIlm6A5cXlk7C/jxm5J/nxaDRZkkOn8vC
	 0I7P4KPG6agF3gg8N8hV1KLHufdUAnoXeXX1k62h3mUNB2ba5tgWAnKy8Y5m1Me04hJ8c
	 cUp+xw//Ab+MgG3xke7Nz2pfPxQ1KJ1Sac8GpOJyJZLxVyijJwHyCGDI/x9MEASKRRR5h
	 V0V/aa1EOWH8BIH57ZdhkxoQV81UodzEv5SShd8ITFYFzBSAiYGGSNGhKI3DiTNl7Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=zRa64QEh;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2290606A31F
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 17:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2290606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=zRa64QEh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1796577796; x=1796836996;
	bh=c7qMbeI1Zsfa96Ohk4O6ohTjDBNeWtKxvhFYJNCy6SI=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=zRa64QEhylZqEhrknr2dJ30QOLz44hdkLnR8WOvKt9cNY2NTuEHKUjZbjEpd3d6d+
	 dN/1eMiTxP0EglInjxojLgGr0njzaEnz8Z1KPju17LvFIYU/a+wZg+IjEm1qFBng50
	 TsXRy7VX2zoZ1hahw42Irvllo6hWO4cB5mk5RxUsw0HiReI9sLywEq6WYo43TSD+qK
	 UGu2xHkgjUHUA03+LGsW3Qs8fci7UA0+oNvxp02CZamO7CfDga3cCsrGJC/PyhVsd1
	 wblyDM0WgqzE3d0Y5dcysz5lCMTmZ5wOmgr6JVnBjAxQv+cjdATdDeuWjzl9RPjMre
	 G+PxU+YO4qJzg==
Date: Sun, 06 Dec 2026 17:23:11 +0000
To: "linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>
From: bot-gn@proton.me
Cc: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>
Subject: thunderbolt: ASMedia ASM4242 nvm_active reads return data from offset/4
Message-ID: <IUS3f8SD-9o92uL8kP_PJofFY8rHY1w8iLn_fH6R5inYtF-Tx7V611HtVtfBGyP4A06xtmeWqfc2TTZl9xAn_7srB62UKUc3cqqq9CEXurk=@proton.me>
Feedback-ID: 216910033:user:proton
X-Pm-Message-ID: 966b0d664189f5c74cd1dddfee144bca87617aee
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

Hi,=20

On an ASMedia ASM4242 host router, reading the active NVM through the nvmem=
 interface returns wrong data for any offset above zero: a read at byte off=
set X returns the NVM contents at X/4. Hardware: =C2=A0ASRock X870E Taichi,=
 ASM4242 host router 1b21:2425, =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0USB4 router vendor/device 0x174c/0x2428, =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0NVM version 200011.250617 (reported by the driver) Kernel: =
=C2=A0 =C2=A07.3.0-11-generic (Ubuntu 26.10); the code in question is =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0unchanged in mainline drivers/thun=
derbolt/ as of v7.3 How it shows: - cat /sys/bus/thunderbolt/devices/0-0/nv=
m_active0/nvmem gives 512 KiB, =C2=A0 but only the beginning matches the im=
age; the rest repeats/scrambles. - 4-byte reads with pread() at offset 4*k =
return NVM byte k. Reading =C2=A0 131072 such dwords rebuilds the first 128=
 KiB exactly; the image above =C2=A0 128 KiB cannot be reached this way (th=
e offset field is 22 bits). Cause, as far as I can tell: usb4_switch_nvm_re=
ad_block() puts a dword address into the NVM_READ offset field (tb_nvm_read=
_data() passes address / 4). The ASM4242 seems to interpret that field as a=
 byte address. The existing ASMedia version read in nvm.c depends on this: =
ASMEDIA_NVM_VERSION 0x28 and ASMEDIA_NVM_DATE 0x1c become dword addresses 0=
x0a and 0x07, i.e. byte offsets 0x0a and 0x07 on this chip, which is where =
the version and date bytes are in the image (header: 60 00 00 00 01 01 0f 2=
5 06 17 20 00 11). Test change (not a formal patch), which made the full 51=
2 KiB readable: --- a/drivers/thunderbolt/usb4.c +++ b/drivers/thunderbolt/=
usb4.c @@ static int usb4_switch_nvm_read_block(void *data, + =C2=A0 =C2=
=A0 =C2=A0 /* ASMedia ASM4242 takes a byte address in the NVM_READ offset f=
ield */ + =C2=A0 =C2=A0 =C2=A0 if (sw->config.vendor_id =3D=3D 0x174c) + =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dwaddress *=3D 4; + =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 metadata =3D (dwords << USB4_NVM_READ_LENGTH_SHIFT=
) & =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0USB4_NVM_READ_LENGTH_MASK; --- a/drivers/thunderbolt/nvm.c +++ b/drivers=
/thunderbolt/nvm.c -#define ASMEDIA_NVM_DATE =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 0x1c -#define ASMEDIA_NVM_VERSION =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A00x28 +#define ASMEDIA_NVM_DATE =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0x07 +#define ASMEDIA_NVM_VERSION =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A00x0a With the module built from v7.3 plus=
 this change: - nvm_version still reads 200011.250617, - the first 128 KiB =
of the nvmem dump is byte-identical to the dword- =C2=A0 by-dword reconstru=
ction above, - a second dump is identical to the first, - the image's four-=
component table (sizes 0x20000/0x10000/0x18000/ =C2=A0 0x1c000) matches the=
 vendor's published update image for this chip. The write path is probably =
unaffected for full-image upgrades, since the write offset starts at 0, but=
 I have not tested or used it. Two questions: 1. Is byte addressing in NVM_=
READ expected for ASMedia routers (all of =C2=A0 =C2=A0them, or only ASM424=
2 / some firmware versions)? Szuying, could you =C2=A0 =C2=A0confirm from t=
he ASMedia side? 2. Would you prefer a quirk (like quirk_stuck_pending in q=
uirks.c) or a =C2=A0 =C2=A0vendor check in the read path? I can test patche=
s on this board.=20

Thanks, Alex S


Sent with Proton Mail secure email.
