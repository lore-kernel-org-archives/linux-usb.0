Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798395627;
	b=DZP159wnCJ+zqje7uRfnLF0uJ/HsYJWaS+P+thp4w56CvIdg67DVXJnWZLXQa68JBHs+
	 q3T5vxf+aL70btLJlsufssAYeZoOixD1nFWnIkiVNI/jARo77U5P6C3QOFSlHA9t6vD6e
	 Iw30xP3cUPguglQRs+wNeyng/ob8rKRJxtVpLXlWenagW6tTMkiDukMcX7lGJAGcweQWn
	 +cUemOT2skBRAfkxUfKwbGqw5lqzlRGIKPMTAFwfvIR4QWhMoJCuu1p7jxhkvaZH4BZj+
	 opyuKqeFRbt2Mr14yKJlC9sbmeZ3YVOV/f4fP23RpoWF+QN7gEnHlwBQL/LSq1rqCpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798395627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=KBHm0aU8gHaA7pFJKf82vdOoEKGwxrO0IUw+Xqp2FgY=;
	b=diQ3Jfce5ONKvSd9BOAhx4wFXIRmrsg/sVGmymA1sWwGyPPhvfqBkhunUI1tBlS7qYw2
	 TTl1RKDUgIGoVfhOLfawTubjpvqlGVdopnY85PcxbWsgjjKFCNpdDdr59EIRB0vnyAiR4
	 JoV+klpf2iOuFL7KUBKg7bPi1cComxPj4ZaUhCa2mWYPUgPFyvgtYNy4x1DmHvQ3BKiPU
	 +ddf8NRSpuoZTGm9/qGg9POLPRXYS4F7gO9a6r0tm82Bb8BCL9HFm/zmcFZmcTMd90SUC
	 DscmMyldS9B7IlzmX4UA0zyAkxAGJHTmQMVvDBIn7/sk8VG4rQS7jWrnlpYHguUwkpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="a7qaFUU/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FCA6606A31F
	for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 18:20:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FCA6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a7qaFUU/
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c567aacc198so678614466b.3
        for <linux-usb@vger.kernel.org>; Sun, 27 Dec 2026 10:20:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798395625; cv=none;
        d=google.com; s=arc-20260327;
        b=mc/fiRbH+OeMGkKEo4FWzS9ohji60BT4Ufy87QFFc69EjVpDpoYWg/OPtvP8e4rz1x
         YKl7RyPQBACO/r6mcSjvFzkyHV2K0UCvFWVnYqMYT9WxKTTA2WMdRVsU0swDdwjDJHvW
         1o3yQyi9nHm4+ti/YgqORTO0ViD0tM+z/YukKPwef7nULwIifZTWG0VD9yuv5dVTjO2n
         etKTbkHT6+Vh/MvOB0BCAmXf5SyXoA+Thi/3pjukbs4QQCYCBZTcpwMReOPFez206HcU
         EfATYBkmyKJhs675q6TQcIROqClWeXeXnOJZRiCKv9Y6MPFW3KeG2thAduFjMVZRICUu
         gG+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=KBHm0aU8gHaA7pFJKf82vdOoEKGwxrO0IUw+Xqp2FgY=;
        fh=JMX9+DByZRjFBtF2rt3Y3SWT6ModOjHqi5Rwn4hcfcQ=;
        b=EemywFi+cvIl1pcDHaQ0hoaueCEPjnbcRDuL8JTdYL8aUPkfiZyIbHY/Kv2W04pd3q
         piJJPv146yHmwh9UD0UO6HCgWk3nOt+tb0YUJ3/itcRhvkCybtnj04FDU1OQdUf3i8iL
         OT2mJjCtNNxIywGPryqsTFGRa2Kx9tehHOu82bO8B+vpmcppYSEgQM9zMxtGYETgizgy
         MsQzgnNKeinoXgH/Euq8aNeIlqp82v+Vv4JpWfNdeyHtXNIBlYAUcbOD6DaMgj9jOcQW
         AbbXh/bKUracnR3/uaSLDy515IRoMZ5ZoAqjmwnoYnVRnys68uGVJtJehXRZLQmxfsiD
         Q+ew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798395625; x=1799000425; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KBHm0aU8gHaA7pFJKf82vdOoEKGwxrO0IUw+Xqp2FgY=;
        b=a7qaFUU/9PkeQoXe3+gh1y5aY0+raRTL25pT8ApfD7oKSsx1jzhLEqP3Qi5ekfjlL0
         q3dhVVs5udmILMkDTfd8SUA7Q3I+WIVMCk35RU3Gsv1cz2gvVmlWEJHKHlmYd3Mvxz2j
         bf65sZYdTFO5uooyof3hxSP13j9a3bol85B+dw2dyeBBBk1d0hO09Cbw4tNpu3ND8Xjw
         9PAOuw+T/vf64NsQM6KGBgWFgPJODnu4i3JxqPjcI0OtzYxAR8R+uROw51fXPHlZ643G
         af++T+21X7HM769ysRnSSEtMI5zCrbP2LMyQyrHZ2ql0ZxsBkHtq+Y3SNTtdC6yJhZVM
         bO3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798395625; x=1799000425;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KBHm0aU8gHaA7pFJKf82vdOoEKGwxrO0IUw+Xqp2FgY=;
        b=AQXS71dKeWGeizIhqAwETOYHB5cI8SLWlVW0ZgRd5FVWkEKJBjYqW6sgvrOMvRiCxi
         J2pG4CkcHAfrQ3I2bfd8bZ4XPBza88d6H0MrmIX9/4dcRjDiCllFTzBH44VDzyD8O0R1
         zSsfaWltm0MUQAJB0KRPBFjk10PvWsYA7+Hy57cqBNzL1fLmrfyp/w/Taf9Z+97g6Ox5
         E8rJ7lFUy/6r3Y0aKs5jm8M3jG148bZzyH67lLUcmCBqrjzY5DlsPR9sPi5YHZPiaoMY
         KqeS4Pbz+30KIv8Ehr++1fnMH4a+Ul0g4tVGW68XInroiD7sc52bH65ROw0pfjpNAmp4
         ZDfQ==
X-Forwarded-Encrypted: i=1; AL+hErH9vJG7n4EnBVz7en3khHKEf8iyVmKE8ZihC1kW/K3nZtslzk1KOsb647bWmuy77i1jgYgammK/nqk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGP1k9rbaLNwTdN8uZz/9/szmpDnOydb0hboR8mvp4C7f1LyG/
	ZxezML1Q2jY1NipKCCVGPrixvmmAW/csoR/dxNFNAhcPk7pSKbGVNk1biLoAISAj+Yt9WmIn3wE
	sWMpOWIJ3a6p/nCB8UTe38KGxgRRqbqfuFD7wEyigIQ==
X-Gm-Gg: AZFdTZcf1WRDW7B6XofcjKWJCoUNWUJP40Z1QIIJJPfIPUKBIx103CFgDPByIJLpx1H
	YnkfKXOQsoEROQ2RfdDP4MeAODO4GouzNim7/vwv09uQGUHIanBngxM9BswCYbY8txSRGFXrhML
	g/LPG+fMd0LIl8PBPglkgoGikHGjUWIguFTnTujt7YUzZCe5tXVa5WhjUicJ+PHwkCGgeB/6oh0
	fDUOnOhIsjFmBX1qgas80RbqDS7VbdWaPY+Bl1ZueWiZFxXAgIK76uomvpXeQt6TQJvC7oq42Y0
	Y/qmwo+PZ9xiM3K1rptMvl6F/izOS08g1NfcRJMLgfV0+x8uLnRMRfW87eYB4+AlZChietxq72W
	5xmIGWO1lhJrIMzaEG/+mIePueIuRYqZRi/ZFh/w4wxeBEJXjS0fqfOD+b1E=
X-Received: by 2002:a17:906:a49c:b0:c50:4b6e:329 with SMTP id
 a640c23a62f3a-c59ea7be6a2mr1051875466b.15.1798395625575; Sun, 27 Dec 2026
 10:20:25 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?0JvQtdC+0L3QuNC0INCa0YPQt9C40L0=?= <dg.inc.lcf@gmail.com>
Date: Sun, 27 Dec 2026 21:20:11 +0300
X-Gm-Features: Aa3M54rMAndm7wObIhWZPvlgPYLBK_BBat26ggGweipqSWeNfpyl9Fl6aOK0yfs
Message-ID: <CAJHJmhwYC6-P7iiZU7MO0TcRfk4kynVPuKayZuWz6gPZZpiXog@mail.gmail.com>
Subject: [RFC] HID: script-and-delta legend metadata beyond bCountryCode
To: linux-input@vger.kernel.org, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi all,
More than thirty years after bCountryCode was defined in the USB HID
specification, it remains effectively unused in practice. Nearly all
keyboards report 0x00 (Not Supported), and host OS stacks ignore it.
This is a request for feedback on whether a minimal script-and-delta
extension (exposed via an optional Feature Report or a future standard
HID descriptor/usage) makes sense to prototype in Linux and propose
upstream to the USB-IF HID Working Group.
Problems with bCountryCode:
=E2=80=A2 A single 1-byte country ID cannot represent dual- or multi-script
keyboards (for example, Latin paired with Cyrillic).
=E2=80=A2 Country IDs map poorly to physical keycap legends. Within Latin o=
r
Cyrillic variants, almost all positions match a shared base layout
and only 3 to 6 keys differ via swaps or diacritics.
=E2=80=A2 Classic deadlock: firmware ships 0x00 because hosts ignore the
field, and hosts ignore it because firmware ships 0x00.
Rough proposal (~20 bytes for common keyboards):
1. Base script bitmask (2-4 bytes): declares the base character sets
physically printed on the keycaps (Latin, Cyrillic, Greek, etc.).
2. Compact delta entries: a short list of (usage_id, unicode_codepoint)
pairs covering only the keys that diverge from each base script.
Leaving bCountryCode untouched preserves backward compatibility, and
active input-method selection stays strictly in userspace/OS policy.
Exposing the parsed metadata (for example via sysfs or udev properties)
would let desktops and tools inspect actual keycap legends without
guessing or prompting users to press keys next to Shift.
Before drafting a concrete binary layout or a small test patch (e.g.
against hid-core / hid-input and open firmware), I would appreciate
thoughts on:
=E2=80=A2 Whether this fits better as a standardized HID Feature Report usa=
ge
or a descriptor extension.
=E2=80=A2 Whether exposing raw script/delta attributes from HID makes sense
alongside existing input/udev metadata.
Thanks, Kuzin Leonid.
