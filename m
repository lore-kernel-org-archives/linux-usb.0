Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796678676;
	b=ajLXgxvuxmLGsEVeW3gSDNDmDU9unT1HbnePwYOUOfBapXNu/WYecV4l1INh4oxXpUjX
	 4ByLi6TKF+RYw2V36mU2x+a9MOHfv2ozJ1HvNt7i/97DtLx4xI1r4GGOtCX61oekX/hbp
	 P81/B7bYDbNpZ3RQQvqsvSH62XVp4Lu9q3/Z7wctEPLWOTKuM1I7fK+pl5H9+tLDAPv6S
	 dtl6MR/hMOYMGiIJaEcKKIfnfp1ZGiefTGs0IcGmS7vC/3iIT4MeMGg/ldGhSjs8lODxT
	 uuPJDI91XKCIAau+ay1AE5scha+A41RtY1YbFnZcrfScRaEHwB8YsnLT7f0lQzVSG+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796678676;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AzEFqHWMpCQhfbKM04sBABG0tQMatXVyPEWyxTvd8SE=;
	b=K45JPqPqJfH9Uv4aDJywVhBJU0mzjWnO6YkVXS3poyZaw3w4KjaNy2ca80VHLt11Jq35
	 2Ntf2SAyPzola192HyMThcjX07AsTqs+ypVDgXZVWoFG0lWuSQvb+KU8emb01T6na3aeQ
	 THMBNehmB8Dfdx52/M5GeSqWmmURnrV6iB9DEbeenGqa/NUb7sFaki9vXNM7cDIkSjGLW
	 trULFQml/u9P5tFMbKs4/6ffi/bIX5tEmGXKrm+OArCM5xQvQKVLHjXVXqBBjct+gOoG/
	 tgvKD2K1s5yZ9zLUbGpsGNtaVl/3LUCa9EcBcR/Re8FNXoHmNoQnkniRW/c6ywNxr8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZTBTgO8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF58606A32D
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 21:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mZTBTgO8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 205B91F00936
	for <linux-usb@vger.kernel.org>; Mon,  7 Dec 2026 21:24:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796678676;
	bh=AzEFqHWMpCQhfbKM04sBABG0tQMatXVyPEWyxTvd8SE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mZTBTgO8CzY1F+PSCu5z1hfAtOYlzwZ5dcqaVEt9gORiYWN2YHq3t89Z1em2Oqr09
	 qR8GhlpTlIFfHoM6YDkjEmwmk5pwxZ+MptPI+2jfdQEnrz8+s0UsWq6Rd+VSCb9hfj
	 mGxvU+V7epw4ZSnVCZbRcxvzaF/p1/Uh6pWZHwEBzTC5mJZJAVXfoIDmcueg0CrfLc
	 lt2A/H0LWGrFie8e4RXJNgiBP7YbsadIG8co6OmZXDdMb9muwRAM5nKSNXpR0tnCmQ
	 8EmRFln9ss1pcdcZkawC6Ngkq+hx56gqxpW44Ptjm5M0+0bj7GFYqkzZ7jVtZWsytT
	 X3oEgStGKaZ9A==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c3a86bdcc4so314229e87.0
        for <linux-usb@vger.kernel.org>; Mon, 07 Dec 2026 13:24:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErElYBb8HebjUSXA4qvQl+QGNRnVM5kNxM/o/C7t9+PRv1vEjJpQGR/Z/JxJn4I3dxMJvTaTfuoPOnA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXJ9KOBWBIcSLSdkpECTKMeDcS7db0+aU0mX1yZ/2bU6Gt7I45
	s8khKyoPvtdJw9hEKujxhhywhLO4CyOVhTEEoHfIApdHn6mxwbqQxkMDMG5jZIYUffzUcan4bG6
	0vf5bcNuwThoVRP5WCh+t8FF0d6R1sD4=
X-Received: by 2002:a05:6512:308c:b0:5c3:8271:7387 with SMTP id
 2adb3069b0e04-5c38617e067mr3041162e87.39.1796678674556; Mon, 07 Dec 2026
 13:24:34 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207204041.9687-1-christian.poetzsch@kernkonzept.com>
In-Reply-To: <20261207204041.9687-1-christian.poetzsch@kernkonzept.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Mon, 7 Dec 2026 22:24:22 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0htQdbmWBXgVsNeH3urtDsirtYVXxcn8CWxysz_0B+96Q@mail.gmail.com>
X-Gm-Features: Aa3M54pmTslfFE541vOAoXdRzcBYcojrbtqZb8W8ZekbTZ3ocsNEpt2EA4N1pjY
Message-ID: <CAJZ5v0htQdbmWBXgVsNeH3urtDsirtYVXxcn8CWxysz_0B+96Q@mail.gmail.com>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: =?UTF-8?Q?Christian_P=C3=B6tzsch?= <christian.poetzsch@kernkonzept.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, linux-acpi@vger.kernel.org, 
	linux-usb@vger.kernel.org, regressions@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 9:43=E2=80=AFPM Christian P=C3=B6tzsch
<christian.poetzsch@kernkonzept.com> wrote:
>
> Hi,
>
> since 6.12.119 the USB-A ports of my ThinkPad T480 (20L50000GE, BIOS
> 1.56, EC 1.22) lose their 5V supply. 6.12.118 works, 6.12.121 (latest
> 6.12.y) is still broken. Kernels are the Debian trixie builds
> 6.12.118+deb13-amd64 and 6.12.121+deb13-amd64. Mainline not tested yet.
>
> Symptoms on 6.12.121:
> - As soon as a USB-C power source (the Lenovo charger or a dock) is
>   connected, both USB-A ports on the PCH xHCI (8086:9d2f, 00:14.0) stop
>   working: devices do not enumerate and a phone does not charge.
> - The kernel logs nothing at all, no connect, no error.
> - The ports stay dead after the charger is removed, until a full
>   power-off.
> - In the BIOS setup screen both ports supply power.
>
> The xHCI's ACPI companion uses PUBS for D0-D2 and wake (DSDT excerpt,
> PUBS is the only power resource it references):
>
>     Name (_PR0, Package (0x01) { \_SB.PCI0.LPCB.EC.PUBS })
>     Name (_PR1, Package (0x01) { \_SB.PCI0.LPCB.EC.PUBS })
>     Name (_PR2, Package (0x01) { \_SB.PCI0.LPCB.EC.PUBS })
>     Name (_PRW, Package (0x03) { 0x6D, 0x03, \_SB.PCI0.LPCB.EC.PUBS })
>
>     PowerResource (PUBS, 0x03, 0x0000)
>     {
>         Method (_STA, 0, NotSerialized)
>         {
>             If (\H8DR) { Local0 =3D HUBS }
>             Else { Local0 =3D (\RBEC (0x3B) & 0x10) }
>             ...
>
> sysfs on 6.12.118:
>
>     \_SB_.PCI0.LPCB.EC__.PUBS in_use=3D1
>     \_SB_.PCI0.XHC_ state=3DD0 real=3DD0
>
> sysfs on 6.12.121 (on battery and with the charger connected, also
> after writing "on" to /sys/bus/pci/devices/0000:00:14.0/power/control):
>
>     \_SB_.PCI0.LPCB.EC__.PUBS in_use=3D0
>     \_SB_.PCI0.XHC_ state=3DD3hot real=3DD3hot
>
> Evaluating \_SB.PCI0.LPCB.EC.PUBS._ON with acpi_call on 6.12.121
> brings both ports back immediately, also with the charger or the dock
> connected.

So something is amiss because the power resource should be turned on
when the xHCI is resumed.

> Reverting these two commits on top of 6.12.121 restores the 6.12.118
> state:
>
>   5b9a6f177d60 ACPI: PM: Avoid initializing power management for
>                absent devices
>                (upstream b91ad39f29ce, 6.12.121, fixes the one below)
>   4c20b872f666 ACPI: scan: Stop calling acpi_bus_init_power() early
>                (upstream 2f4ddf2bd1ba, 6.12.119)
>
>     \_SB_.PCI0.LPCB.EC__.PUBS in_use=3D1
>     \_SB_.PCI0.XHC_ state=3DD0 real=3DD0
>
> and both USB-A ports keep working with the dock connected.
>
> Before 2f4ddf2bd1ba, the extra reference described in its commit
> message seems to have kept PUBS on permanently on this machine. Now
> the xHCI companion is in D3hot, PUBS has no user, it is turned off,
> and the EC cuts the port power once external power is connected.

Keeping the power resource always on should not be necessary for
things to work though.

Please send a dmesg boot log from 6.12.121 on this system with
dyndbg=3D"file device_pm.c +p; file glue.c +p" in the kernel command
line.
