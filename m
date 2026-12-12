Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797095001;
	b=Fg2jkLkWnr7d+cPDaG8o1YWP3klQmleDa9617yXKIThuLEb+GG3Dpcse0S9+sueKPmch
	 2FYGVoOKwYl820vB9AkWHC9gEYV055oWaMIO0HAt2TAqOqTQfQvcYAt0WqQyzj7lF8U6M
	 QzCIbxkSAgYMs6Kn5iB+qXBpNdOxJEc1rVGkxF5eScGJ7LKHVxD2ZvNcPVK5i9/jKICb4
	 ynt6kDNJVxU/5UZATbupgdultlUPlvIuXauVDL+baJwVyZsAxUeO28pjavjvhgPh//2YG
	 8/hwTktjkXxtv6S4ZLXdEDDPZURAqlRtVpjKWV4MeRdN+jIoBAVInL0YOloE3YdKqZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797095001;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=mmZNWhVkmoChovxe7z+AvNXjXY/epuPxyOQI/ZiMetU=;
	b=G22MCambrUDn/bdewAAJ1ItWfTC1rXdbFBHwdovEz9xGIQTWEkBFMMjS1JExaOTO1PUg
	 1ZxE8P0bc0Z4fWVkgQSvFS0GSrJt7SJDfZNthYIWLmpMnvgJq0EiSzTfQJCqXPsSiy1yY
	 h54CdMdGfqvxZD/+SmYConGKH6tSVvw43e71KcftkNXS06bKF5U9Vg3zDFtxOVt1P2gNC
	 9ijeVWOLlQtraeeRFQd+zM7Zn+6ldakpkA/TSDfV+NjgPUGGNAhq6sUuYA1XcuIShma9k
	 8aF55jEtKQ/DzCgITUVu29nOK+SZXxmt8xMAPbj4SvECQ4sy9f+25cwTKgQARhUGNvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nyh89BrS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DFD9606A31A
	for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 17:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DFD9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nyh89BrS
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1114396f8f.2
        for <linux-usb@vger.kernel.org>; Sat, 12 Dec 2026 09:03:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797094999; cv=none;
        d=google.com; s=arc-20260327;
        b=debKd/Cnt+V7XrOdHrpDTBIJ19qxR1nlRN5SxYiPC3Sx5zBwkoxszdhGhQhy1YrnFV
         NYNjMq4aVCPmuGCNfP6l7WyXxX07TqgRZGWnTZm+NXjOIOvlW9N5AWhRHRD1EveiuSAk
         yqneAUGe8ar+Udc4hH2f46ggxsxvcLJTKzqoNizjMrQXJ/JdsWAtcsh69lRxdXsV1kul
         9n92EMlmQSyv5KsQZsZ28CRl8nd59qujnnoh4q4thoaabEjF0ojrTOr9AYF3vBx982Rl
         pV/60KKXXLY4uyn/462BjmURhZN83fLmFrCUBdTEjNSX9cD7qMLTL9mcK5uH9xzcnDei
         flYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=mmZNWhVkmoChovxe7z+AvNXjXY/epuPxyOQI/ZiMetU=;
        fh=EXvod54haMZOrxHM7rJ89LIozMZnlA//6fnGzrirPDc=;
        b=DwIDOipa1xFeF7EEOktqMChu1WbmFvMY4C9K6F579W9/YqeIeg7LFZnMJOxU91FERU
         H3Kn0ztuuRNu4eOngfx6CRIA/dsbr9JPHrwbw6hqKaN3QETNJFHYzKoiJedF1+YHeN7Z
         O1K76upaypZNXH07k6e2kWL5XUartQobWY7k1G1zyH+ThcfV2mhefHyBmUC3Mm7evkql
         GA7eRDRjryjK+EuNT+HPHLMyxM+qxeon2C77Ren04rCR7E0IBYU5fq9mxlSp0b4gUGTM
         98dudg0AQISXotOXAfefdWXIJzGM0rg2VlDvdv5pJKA/JsgrLSMBOwtaNpXFHQOGQ+s/
         o3Ww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797094999; x=1797699799; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mmZNWhVkmoChovxe7z+AvNXjXY/epuPxyOQI/ZiMetU=;
        b=Nyh89BrSBURXzPX1r06VKYHCeNHDPY9FMvT/dTnOXcEk2VvLFzML26HYxUwhSR9RVY
         SzVbZkn7PAzonKFRhriJZGd9tc/+wqMuOcXtu2fMlhobTDm3YANkXjoPHPhr65YVeQ2B
         LeCX8xP/jOEpol71doh8v34MKqUU2ZbPvnVJDAMEB7NL7OaSx98ehWzvO0AadvTP6mFj
         YqiCXR1JwiuxVSY17MtgOzMrw1WEeSwtkffjDXqL1DZdy1rN74DwZ2vji6vkFhf5/imf
         Ijv4jc1XYxPtjbw7mwJUiswKjbuRdRBelXDHoMKMMapRvP6Z/Qo3ZfAYcSiDxiX7YE4e
         J2Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797094999; x=1797699799;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mmZNWhVkmoChovxe7z+AvNXjXY/epuPxyOQI/ZiMetU=;
        b=QxgjZy8e0E9HXnJe5aD1whvymG8Lt9meDsLsdQJSEG6XlTQhJKojlRDqUQicfAsAeD
         tAoTLL9yharilVFeQkuYZla55t7XgXAmx5WJrgcJX4PybCF/2WlLFZIQFJtUFDrWfwLc
         6hDcwAKX3jvdN0OYq3PRFhwDXOLuRl90MoHExh2G5ylJ5RekU3FkdN4h+AQbVOCgvXX+
         QOiIUwg6790eNi/qMC5ZPm8IvotxG0p5DyCU/pQqaCodrpmkqzjoKR9nJmy8ByqbXpJn
         nsOUIwYswmBglDRkREj8CWT0ectnaOVATgXaFe0kVa9IIbDOohRj02X9R+78683Rn6X2
         0quA==
X-Gm-Message-State: AB4q+uG2ZhOFqhRxjoz0HPLKg1EETFUQXgONyFeKoa2PnL661eRHtzbC
	qYtCRcGkWIfVNuWB17dHZXF0Iqp2vttbU/lgWxbKm8Zt5g7i1XGsjRQmpPiy88iktbttgalcxTy
	VlwRUnf0P1JlGqMeKqbDlv/n92QnXbb99aRoLM8IWbw==
X-Gm-Gg: AZFdTZfQ8zH+jv4qaghcbYG+MSD4V2ZSzdrz/XZOr8ygecwLJtgYki+1gejOxrFvttQ
	Z3RIQcWZ57NFXW0eA1+thjj1WWToHmU74xMOfTuOUoskcSVUZLHEI0d5rHeWVdL7ls5E0wmHs1D
	fKtezeHs3VyzR/Aj25Ip7VsheYGvSPYq+0b1KvhUggfpTgRzDGgWkUeLQx55TCicwFh8OGR6txd
	HcZ+kpUZ3JLp8MHiU+/S5HyqGC6tCQxbWFPJW0FhnC/auYtD+MG11lQN30KEtQ831Hz7cFGZsb2
	E6Q/Tcrbr6eYa+pG8MEjGvcxXLXNm/IgIpJbSI8gGQLBVAVMYh4QwL6xSvMWrZ8sl/2bav0Oy3f
	Zd0oFxXlNUodOpJF4YUpEH8gaJetiYgWBhIuMNkEu1E6vReP680y6/aY+Jg==
X-Received: by 2002:a05:6000:4704:b0:4d4:24e9:68de with SMTP id
 ffacd0b85a97d-4e4e6d76272mr3920338f8f.57.1797094999385; Sat, 12 Dec 2026
 09:03:19 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Stanislav Kobolev <anonaboba@gmail.com>
Date: Sat, 12 Dec 2026 19:03:08 +0200
X-Gm-Features: Aa3M54qszi7emLjioXz5bVl-TUprQQDIjboo-yPlABrWueiv61qE1aEqp65QQXs
Message-ID: <CAB96pQVmKOcvyhbCn7YHKh1-hGGcAJCg5BnpmNo5HpWoCVdgDw@mail.gmail.com>
Subject: [BUG] ASUS FX608JPR: UCSI notification timeout after s2idle
To: linux-usb@vger.kernel.org, linux-acpi@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

On two separate resumes from s2idle in the same boot, ucsi_acpi timed
out while re-enabling notifications. The rest of the system resumed
far enough to log "PM: suspend exit" on both occasions.

System:
- ASUS TUF Gaming F16 FX608JPR, firmware FX608JPR.312
- Kernel: 7.3.5-2-cachyos-eac
- UCSI ACPI device: USBC000:00, namespace path \_SB_.UBTC

Kernel journal excerpt (local time, UTC+02:00; wrapped for mail):

2026-12-03 21:36:46 PM: suspend exit
2026-12-03 21:36:55 ucsi_acpi USBC000:00:
    failed to re-enable notifications (-110)
2026-12-04 18:17:06 PM: suspend exit
2026-12-04 18:17:14 ucsi_acpi USBC000:00:
    failed to re-enable notifications (-110)

In the shipped ACPI tables, \_SB.UBTC._DSM function 1 writes the UCSI
command to the LPCB mailbox and calls LPCB.SEC1(0x18). LGPA case 0x09
copies the response and CCI back and calls Notify (UBTC, 0x80). This
identifies the firmware interface, but I don't know whether the timeout
was due to command completion or notification delivery.

I haven't confirmed that USB-C attachment, charging, or display output
failed after these wakes, and I haven't reproduced it on a stock kernel.
Which UCSI and ACPI debug logs would help distinguish a missing command
completion from a missed notification if it happens again?

Thanks,
V9EQ
