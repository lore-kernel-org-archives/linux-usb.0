Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796588446;
	b=4kvCqX3c3WDLD6Eb9XOoZj6p/x7GZsj2f2lPwKTNwUJy1FADTsXebLLEM+7o3u8XywzW
	 3HYZ19jNugazAMwb+SI2vIYzuB+JRAJM7ComKOacN0Y7cCtlsHFDOBSwIIbOo2MGn3bML
	 C1ZVX8IE8wA18zzPdB1PjL212ZpsPLSEHNQr1hommkEHmjmB3/pKHwUCg0fBBUqF15GWF
	 oIc70cftf85r+GFGhOG7K1KwQN+HjeOxyr++uUq07Hnqkw7Hj1t/LyShwvslmD/IpoeJu
	 4ngaeHBF2gNJvBoFGZmr45Vw06HdynV4VGC4noIQs8QkDV+PD3P6Ske4pQ0fSdsH9Kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=+fphsuWhowh83N/7m1zv81umkgPr6/jE9FlXvvT6PgU=;
	b=Weo6k9kdcLMjMwhUDEHg1sNr0pG7BzSFAp6fmaEH1weYl4daiGeNw1hPPwP71oZLLMW0
	 8I01Eam3kmLlBnN11enMplFD943XNN02+vxGqQTwSiqGdQSil2hqD0lhEGzsaiRhu+R28
	 Ja5w9mf1vQsgQduCtva0kx+RCpU5WYZfus5qa789pOx95+bIgYQPtXfxtM0EgcAo48UI/
	 ojeaR4uaPW4Uju/M6+bZgNqrVfozDwRCMt/WxqjF/N48+sDrASa4vX2hyOotUtjNqkuLd
	 ZzaI64Og5nm+yTpo6UIOqbmuobJgH6+q4ic5tKBpSveZlHsCZaxtsoIgn2gcU8RMwGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KsWAYByb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D7A606A31F
	for <linux-usb@vger.kernel.org>; Sun,  6 Dec 2026 20:20:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89D7A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KsWAYByb
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5235be7be9so391413166b.2
        for <linux-usb@vger.kernel.org>; Sun, 06 Dec 2026 12:20:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796588445; cv=none;
        d=google.com; s=arc-20260327;
        b=U8xPv2FPRK6POj99sUM5m9Y2w4maLIGvv4rw7HrR/4uU4dupJARzM0j1+wf/EilcPz
         AzmmqwGiYHVmzH+KwzRMET/2JVEI/eTBevKo//NQhO/2udb9E0ezJNf8z0kqBMZWWcAS
         i6IZdZXUMBJQ+YWU23uMpXfLUJd8dPNDYt00w3FCY3OH+FvM/CZCzliYEnLnpx1laCOp
         8n9Thr7pSFt8NawZlm01ImyFIP4aqcfDc6JxVZouIYo05nI0FTQLCxWMZjxrtb0bL4KW
         yHOJz7uTNtXWKjbaxzv16uNMjVPAeOEJtYkg4f/uhSIiOwAa8hFqI68nLvxpTxEH/XKW
         QqaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=+fphsuWhowh83N/7m1zv81umkgPr6/jE9FlXvvT6PgU=;
        fh=DKoBTeaVLpKJnoNue2SSy+dKeLPLI4FMEZQHykp3lf8=;
        b=eDJg7MBXANghLr0B2pFE3gTlwj8xC4GN810GgGGaQKpOToHeTIpxm/jv/KmSgAg/nK
         CSaBMS/KeXovk5k5K6p4EWUIA1EQY/d7gU8kxMzmZEi5ft6+QQdIDITqAlnSuGz0GYk5
         Lob+zh47QFHe1HLgRuI8tYSjp7QGOia6XNB7BAYOMJ92P2bdw3QOkaA7qb8Hx8NTPkEK
         mqkIBxn+g3PF3f2uEG6bT4dJRya+8DY00g+BGJj2309Ax1AClSUyFnYzUq2UfL73GLrr
         hU8JmoZGYwVe1ETIkDuT7JufAeOiw34Kj0bFABmJHC27BqVu6Qu07WwGDomWBi19uvCz
         98ZA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796588445; x=1797193245; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+fphsuWhowh83N/7m1zv81umkgPr6/jE9FlXvvT6PgU=;
        b=KsWAYByb3ONqG/ew8+8gCsu4+G/+Zpr7ErZ46r2UNmNMrJlX35wFJx3EglA23WDXl+
         olTeUc1LRTLI+mBYx4vTZpQF5Ui9V/b8jcDITJGn1qyfK5ZIEdJsp5QGVkR2UOyo9+Tl
         sD+wMCbObCtmgHlVNlTXbf37ixoBwE0OXIhXIDm0qR7kRCCXz2PeRmWqRSao/ykz3Yym
         SjEhs7XjbrDjcjFGa9bc676NbFEvt7lKK9GfiConWcqL9jVm1m5+2x/va/1ISUMqCMJ1
         IXaZCVk2yHLhxBVnohiZgsL9GJ67OvZkiNXs6Cl69idMoH0RFhsARvNyCp9qKopraAih
         Qvnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796588445; x=1797193245;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+fphsuWhowh83N/7m1zv81umkgPr6/jE9FlXvvT6PgU=;
        b=laVOaBFnaefvryD3qN+XeJy6CeS08CPbdMl3Y2ywMQgpQCwsyh4/v8GBR/Dj0sHY18
         vTnwPwqmo3HbSqN2F85sGvU7ddmgtA7dZnBRnDwbebTsjPxyLsFh1/tOB3gLAXuMOV1c
         URRQM5qkir+aCMWYWIJBeKaWYoulKMzzzkaN/aSXqBEfaGUeyV5/6Bf6FU2MqUX6DBbR
         zv0Q4zoQipynoBreeN8Rs0NgcFOF2zgdWk8j6Q1TainuK9uM71uXNkVBFrPQcwDKcMXn
         VYfANiSbVlpLqccOVQL/dXOEYEgiD8IJ/U04q5nf39BoxTRFYUqaMj/PyqOu2UbRjlWP
         hxwA==
X-Gm-Message-State: APuU4Z92g/syg8caXLHTTwqSnsd7tDKmRKN4EGfE9NtwgLU2PYQQl/pq
	xfmIAqm1wM/Vfa3Oz6KucCF/HadoRtD+KZqaxrNUc9fBAeuvlNtBnCf5ceDEo6yZ0VEuHcSmp0q
	qsvsLCdJkSwGiV8G7kEPo2WJ9wcbz2EJknPYD
X-Gm-Gg: AZFdTZcfddihcx8fWQELEYXy0jBbpHi1FJDBZVUP2lumUvPThzRjT08L/jPIBme524H
	6mPfmceKffKXne+k8W4PZn+qy1ek8QtPW4kON9JoKT/T0wG7Pd6YKYy3ZK7mZIuqjqMViGO6k2I
	icMof7FgAXqHk1dwadb9YI2ryliIMoB4BE6aZoZt3ahVU7YiMXBVVrHWyXMAwhErOgv4zz6x7RK
	fVbE4GJzwquLsfiBJlrPAOW2y3x9qRASGOC1N4Yn0kME6WEPupdyYGDb2FbJkx6wOlVpEtgthW4
	pYuV+Bou6384gjtGL16NabbHRNxGFpPEcXVb1vSYEc/+M43X2wkabUS3u88zjaQFcX7RDCSNjXN
	i0L9HaRoUHnf+V9pTezOxiws9BDIi9H2fs71ZpqpDj0Qoy1TFlun+XSDVjgJEOjfihz6jHihmLI
	Cyg9UUBVgMY+XtXTTMPRsculiX
X-Received: by 2002:a17:906:c2d3:b0:c52:6fa0:5f01 with SMTP id
 a640c23a62f3a-c526fa06062mr372299466b.18.1796588444635; Sun, 06 Dec 2026
 12:20:44 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Leandro Peracchi <leandro.peracchi@gmail.com>
Date: Sun, 6 Dec 2026 17:20:32 -0300
X-Gm-Features: Aa3M54pUFQakTzYdHn4YWIHGCtlN_6YfCdAKUoL_9L8kMN8W8X1MlfhJKSkeVHs
Message-ID: <CALuum=EdopeYRDxGf3qYW_W9_ME4VcPe_i5sUwuLbBQ=JZXLsQ@mail.gmail.com>
Subject: laptop powers back on after poweroff unless the TB4 dock's internal
 USB 3 hub is runtime-suspended first
To: linux-usb@vger.kernel.org
Cc: mathias.nyman@linux.intel.com, stern@rowland.harvard.edu, 
	mika.westerberg@linux.intel.com
Content-Type: text/plain; charset="UTF-8"

Hi,

With a Thunderbolt 4 dock attached and powered, my laptop never stays off
after a Linux poweroff: it goes down and immediately powers back on.
Without the dock, or with the dock's power supply unplugged, it stays off.
Windows 11 on the same machine and dock stays off (Fast Startup disabled,
so a real S5), and so does Linux hibernation (platform mode).

I found a userspace workaround and narrowed it down, and I'd like to know
whether this is something the USB core or xHCI should do on shutdown.

Hardware:
- ASUS ROG Strix SCAR 18 G834JYR, BIOS G834JYR.322 (10/01/2025, latest),
i9-14900HX, Maple Ridge 2C TB4 host (NHI 8086:1134), host NVM 43.83
- Dock: Plugable TBT4-UD5, Goshen Ridge (8086:0b26), NVM 41.81
- Kernel 7.3.6 (Arch-based distribution kernel); also older kernels

USB topology behind the dock (USB 3 side, xHCI of the Maple Ridge):

4-1 8087:0b40 USB3.0 hub (inside the Goshen Ridge)
4-1.4 2109:0822 VIA Labs USB3.1 hub
4-1.4.1 05e3:0626 Genesys Logic USB3.1 hub (empty)
4-1.4.1.4 05e3:0626 Genesys Logic USB3.1 hub (empty)
4-1.4.2 152d:1561 external SSD (uas)
4-1.4.4 2109:0817 VIA Labs USB3.0 hub
4-1.4.4.2 05e3:0764 dock card reader (usb-storage)
4-1.4.4.3 0bda:8153 dock Ethernet (r8152), no cable plugged in

The USB 2 side (billboard 2230:2030, dock audio 0bda:498a, hubs, a
webcam and a Logitech receiver) is on the PCH xHCI.

What does NOT help (each tested with at least one poweroff):
- disabling every power/wakeup in sysfs and every /proc/acpi/wakeup entry
- xhci_hcd.quirks=0x42000 (SPURIOUS_REBOOT | SPURIOUS_WAKEUP)
- unbinding thunderbolt from the NHI in a systemd-shutdown hook
- a patched thunderbolt driver that, on SYSTEM_POWER_OFF, puts the
routers to sleep (tb_domain_suspend_noirq) and the NHI in D3: an EFI
pstore log shows the routers sleeping, then "ACPI: PM: Preparing to
enter system sleep state S5" and "reboot: Power down", all clean; the
machine still restarts right away
- Kai-Heng Feng's "PCI/PM: Put devices to low power state on shutdown"
(v2, Dec 2024), both modes
- entering ACPI S4 (no image) instead of S5 at power off
- no monitors attached; nothing plugged into the dock; unbinding UCSI

What DOES help: a systemd-shutdown hook (runs after all filesystems are
unmounted, only for poweroff) that, for every USB device, unbinds the
non-hub interface drivers and allows immediate runtime suspend
(power/autosuspend_delay_ms = 0, power/control = auto), then waits 3 s.
The laptop then stays off, every time (script at the end).

Narrowing it down, one poweroff each:

# devices unbound + autosuspended result
1 all devices, autosuspend only, no unbind restarts
2 all devices, unbind only, control left on restarts
3 bus 1 only (USB 2 side) restarts
4 bus 4 only (USB 3 side) stays off
5 4-1.4.4.3 (Ethernet) only restarts
6 4-1.4.4.2 (card reader) only restarts
7 4-1.4.4.2 + 4-1.4.4.3 restarts
8 4-1.4.2 + 4-1.4.4.2 + 4-1.4.4.3 stays off
9 as 7, with the external SSD unplugged stays off

The hubs were already at control=auto with a 0 ms delay, so they suspend
as soon as everything below them does. So the laptop stays off exactly
when the dock's top USB 3 hub, 4-1 (8087:0b40), is runtime-suspended
(upstream link in U3) at power off. If any device below it is awake, so
4-1 stays active, the platform powers back on. The USB 2 side makes no
difference. Tests 1 and 2 show that each device needs both: its driver
unbound and runtime suspend allowed.

My guess is that on a plain shutdown xHCI stops with the link to the dock
still in U0, and the dock reacts to that link going away (or to VBUS /
PD changes) by waking the host, while hibernation and Windows put the USB
devices into suspend first. That matches kernel bugzilla 219036 (HP
Thunderbolt Dock G4, also Goshen Ridge: laptop wakes after poweroff).

Questions:
- Should the USB core suspend devices (or at least put the links of
external hubs into U3) on system shutdown, as it does for hibernation?
- If not in general, would a per-hub quirk (8087:0b40) be acceptable?

I can test patches and collect more data (dyndbg for xhci_hcd / usbcore,
EFI pstore logs, ACPI tables).

The hook that works:

---8<---
#!/bin/sh
[ "$1" = poweroff ] || exit 0

# 1. Unbind non-hub interface drivers.
for i in /sys/bus/usb/devices/*:*; do
[ -e "$i/driver" ] || continue
drv=$(basename "$(readlink "$i/driver")")
[ "$drv" = hub ] && continue
echo "$(basename "$i")" > "$i/driver/unbind" 2>/dev/null
done

# 2. Allow immediate runtime suspend, deepest devices first.
for d in $(ls -d /sys/bus/usb/devices/[0-9]* | grep -v : |
awk '{ print length, $0 }' | sort -rn | cut -d' ' -f2); do
echo 0 > "$d/power/autosuspend_delay_ms" 2>/dev/null
echo auto > "$d/power/control" 2>/dev/null
done

sleep 3
exit 0
---8<---

Thanks,
Leandro
