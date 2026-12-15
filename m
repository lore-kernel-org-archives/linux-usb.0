Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.134
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797373781;
	b=RzR+rVrygE+t1wL+3ejmSYfwUXTfZuqYD5dDNucu4jkGK7nJyaGihQfl2QCJzkcqmDJb
	 Uwn8GhVp5VTQhv8vVTeWQFk4/bO8u/yIxc8oXTe9317P3Ln24sT/GyEiqfrvid9Nlk2cH
	 ZxI45ZKAC83mfVzwgN+WZXZlKQBsErPNUKedbxia5cFZy7rrKcfK8G1Oj8Bs021w0MTMq
	 ld56jz/lZlemjdTXoqmmK53U10QtShCJmoTPRxUAaF+4lDImcGXcDfRqC7dNW3rt0eMIZ
	 nvU+ql7i6/IqZZujx90ll/uFaZVYibmSOJ2ciK78I79GnXhLBJAsc0oxq+TyxOxm2ew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=puKpK9WMHipR26xEUfRwgO11tQW2EmYTq1HyKnewT4g=;
	b=w6LUWzCXa2HufDSmg3T7EHnKi9KU+oG4b76gEfM/JYwJ3bR9zsKaaCloUlgHBrAwSued
	 Zt2Cb6H7OpO4EZsiOojFnIN8fYAywlKVxlWtdGTUDW+Vb3VXc5uD+6H2CB1LlbzWUT5qi
	 C7jDrbzJIvUTr014Vp+xdxLRqDttp3srLr3mEwzgF0Ieb4nOUX35zbLEl7nC89taDvpo3
	 vbkDLXFJcQFvwBc0nWc6OalxY4FwihT8UenxkXbW610jv0cJpgu1uhwPn6DjDfV1bzJ6R
	 o9GGZ687rHI2YP9mSgk8I8fLkr9NCZMaNViBKJyVQCbGMNs1IY1cjBQxnGxZ1yAa92Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pYXcnqjH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.134
Received: from mail-ej2-f6.google.com (mail-ej2-f6.google.com [74.125.228.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50AB2606A31D
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 22:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50AB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pYXcnqjH
Received: by mail-ej2-f6.google.com with SMTP id a640c23a62f3a-c5578a1247fso70122166b.1
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 14:29:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797373779; cv=none;
        d=google.com; s=arc-20260327;
        b=RYv4qL1RTVOrHwY4I7RYH0geraBQn/Ez17b4hcpqvndZ+c+HMz4+FJ5ymmKcyoS+Rg
         1HJysLFrI2AUwxuhIfnf6aqsprMOqrAzh/CcyWGuYxwiUwu+davwyRwyVgfZyz6A4lS1
         Q2MH07Xbojn5TU+j26d1Eomp/w/9A5QSNZVLgrZ0tzOU0++UjEro6/xyZ85inQg8OkX9
         sMdAXuNf9wScCOfcymD/rXbZ5XmPAdIJR9Z35jYwzTXOrqq31VMBByw/2ljNfhAaPbFo
         h4b9HNtLShMK6szgC7LosTrCcBqSF7HHAeo6a/qqPJOEJ+g9XTKgQMzKherWFUZIStNk
         j5ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=puKpK9WMHipR26xEUfRwgO11tQW2EmYTq1HyKnewT4g=;
        fh=SSSfM+gm7U8mHWBUqk1DD596zXbGXDbb4bBjOdBSTD4=;
        b=oGw0M5aqHNyfuYE5aZmO1Am/VChDSxz8YPDKHQ4somO40O5u/4zKN+44Ys6Bu3bj3R
         WrbR/u7quCxPItFAGCV15b5D940BRmgS6AUJgK5yGd6jN+/a3L0vIug+WCRe+b34VSpI
         TAwO4TBaQUnoD7R9491sodR4vvFShPRe7LXpRJKID5f9LLd7Q+KByrcBG2WXu5ChcwRx
         jjb5f8gCHwILBYZtwW17UqzYO3n6LdntKeVnA9VoPYAUza+LqK4M3+NLYthD0+sVOTVx
         Gku5kUk+5IRbJ0WJJHJbDig+nCTPek4NaxrhQoXMKZX7aBMh+E8HImvAC4x+nOAGKREh
         R6Sw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797373779; x=1797978579; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=puKpK9WMHipR26xEUfRwgO11tQW2EmYTq1HyKnewT4g=;
        b=pYXcnqjHnrank6GaY81QgzmAxBa8gJ61Ens8ZYz2sQwX3sk/J0H4xbTNK59k/QPBbL
         T9y2ElMVvQm3rZ50Kt3Ns+t3PrH3wFzLytUzQoCOQflQojEhT/sI8zMgzx6y4Fe+Xnvu
         7GoCD9H9Z8nBnUdhYOyKurTII28HEzU6QJgqegKdCpsVzWyPVTR+lHwraUGRwbfZhYcN
         Ns5GlCupMvzl5GuwJMmOrAxsNfDBSOlsN7E47B1eEcTozhlyqpQEHQUDSCPKuP3xk+nX
         63nsyyGrqEkiYYMxTzXxH6PPs2QvmIdfRaX1vBuK4tyC7umdp+kmNJQHx2/GsC150xYL
         08Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373779; x=1797978579;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=puKpK9WMHipR26xEUfRwgO11tQW2EmYTq1HyKnewT4g=;
        b=VoqJOqvRNpA6HaK8HROYo2mBlv0v9i4HBds0nYXjI+YZz0T3YLNqw72+yN1rzyFzWZ
         D8KqT+tI2jY6X2ocXTzJlu+tfHPpfnt+T9PjVGT2py+rUFot/GhM2b32zgFpgEQofVGK
         vD97l8zHeizymzK1yqKoCq+OfQgBHkwUvET8mqCpDqyBSrJ2l7T29Kf0Kz08UwAMtMGC
         z5wL9OCI7FRmwf417HSBk8ZY4I1U48PV+nPyKrUUaviCXsh3ZeaIyDTA/rlgX53KPU/R
         fgZL1hmUL2akTvD8Il5ynf3Dc8G3bsPMO2eVTBOjhz7L3nWIuiGI4xAmw8p6RmupeXg3
         cRCA==
X-Forwarded-Encrypted: i=1; AL+hErGKo1zgObTOSuZe8iPY7C6mmPYIdoPGqSPtYWVvEm5zUdoLhWlBPi/uOYwj7NZiJxyHU7gH5dNzAeM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFChwxgufSae6r+RI5gtz275XiPlyLuToiDUGKiK0TJp4DZV7An
	8/gEk6FGV4Zqihn3RR3FTz8a2BYQcNkl28ch4rSYG9+XSWs+jT3Hks7f6ZkeDbtoPiLxLublL43
	9LXjmpHbLZuUGWZb+IP/Tz2xEr9C9OKmad2Hi1yU=
X-Gm-Gg: AZFdTZfl1PXHmOEOtkWldiNVZc5BA9uhI7Y5ACtuOaO0kFK+dsMupdFyMRbpOB7oBy4
	qpR7E4pmiQqcGF+ere3JXHj7rovxxUU1QyI44+06F5j0yz3sXLg6Yef1jks/wNjsso5GMs+RkIO
	GAKdPCoQd86Cp5/taJTCnTTL6CRGkRzSHm10l68fwrI+pPESr91Sptq4+UreZnlNvRb/A++58li
	RdysLJwqVFsk1haZVHrE+PD+ALNA1Yz6R2chtK+Iyw+z+EvE+bMXWms1sblpZXrhWuLGZWQPSJ2
	hew70uGV4vMrYXhtd2GCEHhxjAmB+iazOoghn36qDIqcVDxH80W4duSuJWG1hr+c2tt3ZFj7goA
	z16Y9S7nzpWKWsuSiw9RRFQo7j5J3FG+lJatepWze9Bj8xFa1xEVD1wiD+OBF8seh0kJ0GodH7v
	AD1efhBtOMVhEpPqzG
X-Received: by 2002:a17:907:3f9c:b0:c55:455d:18d1 with SMTP id
 a640c23a62f3a-c566e4a56dcmr77973366b.35.1797373778315; Tue, 15 Dec 2026
 14:29:38 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKj1K6E9UxygDsHDzv5vpKoSCtG2xhzj1keKWN37Na0hd+R9kw@mail.gmail.com>
 <20261215110406.GE210128@black.igk.intel.com>
In-Reply-To: <20261215110406.GE210128@black.igk.intel.com>
From: =?UTF-8?B?5YWo6ZaL44K544Ot44OD44OI44Or?= <zenkaithrottle@gmail.com>
Date: Wed, 16 Dec 2026 07:29:27 +0900
X-Gm-Features: Aa3M54qhBqxyQ1T97KEjMTbp5u-QH2nS52ylJ0TS_jSb0FQfzb4r6QhICJ7jhj8
Message-ID: <CAKj1K6E77oY4FX__6nt0-=YZ4YefVQT3Uc-DvfBFzM3DoeADZQ@mail.gmail.com>
Subject: Re: thunderbolt: host-to-host link does not come back after replug on
 JHL9580; delaying the retimer scan avoids it
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Mika Westerberg <westeri@kernel.org>, andreas.noever@gmail.com, YehezkelShB@gmail.com, 
	linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mika,

Thank you for the suggestion. We tried it.

> I did not check too deeply but maybe this happens because your TB domain
> enters runtime suspend in the middle and it simply does not wake up from
> that?
>
> If you just block runtime suspend via
> /sys/bus/thunderbolt/devices/HOST/power/control (set it to 'on'), does it
> wake up all the time?

No. It did not wake up in any of 3 trials.

Setup: the same two machines, stock distro driver (7.3.0-1004-oem), no extr=
a
kernel parameters. After each boot we wrote "on" to

  /sys/bus/thunderbolt/devices/0-0/power/control   (host router)
  /sys/bus/pci/devices/0000:67:00.0/power/control  (NHI)

and logged their runtime_status every 0.5 s. Then we unplugged one rear
cable at one end, waited about 6-10 s (by hand) and plugged it back in. Bot=
h
machines were rebooted between the trials.

Result: in all 3 trials the port did not come back. usb4_portN/link stayed
"none" on both ends, no new hotplug event arrived after the replug (the onl=
y
message was "host disconnected"), and we watched it for several minutes in
each trial. The host router and the NHI were "on/active" the whole time, so
in these runs neither of them was runtime-suspended. Trial 3 on one machine=
:

  00:18:37.726673 msn01 kernel: thunderbolt 0-1: host disconnected
  00:18:38.144 p1=3Dnone p3=3Dusb4 host=3Don/active nhi=3Don/active
  (no further change in the following minutes)

We did not set power/control on the individual usb4_portN devices or on the
upstream PCIe bridges in this test. We can try that next if you think it is
worth it. We could not enable dynamic debug for thunderbolt in this run
(writing to the dynamic_debug control file returned "Operation not
permitted"), so the log is less detailed than in our first report.

The link state and kernel logs of both machines for the 3 trials are here:
https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug/tree/main/logs/ru=
ntime-pm-20261216

Thanks,

2026=E5=B9=B412=E6=9C=8815=E6=97=A5(=E7=81=AB) 20:04 Mika Westerberg <mika.=
westerberg@linux.intel.com>:
>
> Hi,
>
> On Tue, Dec 15, 2026 at 06:31:27PM +0900, =E5=85=A8=E9=96=8B=E3=82=B9=E3=
=83=AD=E3=83=83=E3=83=88=E3=83=AB wrote:
> > Hi,
> >
> > On two identical machines connected host-to-host through their JHL9580 =
ports,
> > unplugging a cable and plugging it back in often leaves the port dead u=
ntil
> > reboot. Waiting before tb_retimer_scan() in the XDomain path of tb_scan=
_port()
> > avoided it in all our tests.
> >
> > Setup
> > -----
> > - 2 x MINISFORUM MS-S1 MAX (AMD Ryzen AI Max+ 395)
> > - Rear USB4 v2 ports on a discrete Intel JHL9580 [8086:5781] (rev 84),
> >   NVM 61.83; BIOS 1.09 and 1.12, both on defaults
> > - No retimer devices ever appear in sysfs for these ports (no 0-0:x.y),=
 while
> >   they do for the front AMD ports. tb_retimer_scan() still runs on the =
rear
> >   ports and issues its sideband transactions.
> > - Ubuntu 26.04.1, kernel 7.3.0-1004-oem (Ubuntu linux-oem-7.3 7.3.0-100=
4.4)
> > - Two 80 Gb/s Thunderbolt 5 cables, rear port to rear port, 80 Gb/s lin=
ks,
> >   thunderbolt_net
> > - The code in question looks the same in current master (tb_scan_port()=
).
> >   We have not tested a mainline build.
> >
> > Symptom
> > -------
> > After replug, usb4_portN/link stays "none" on both ends. Plugging the c=
able in
> > again produces no further hotplug events. LANE_ADP_CS_1 adapter state r=
eads 1
> > (CONNECTING), or 7 (UNPLUGGED) after another replug; ADP_CS_4 reads 0x8=
a000000,
> > the same as an empty port. Only a reboot recovered it. These did not: u=
nbind and
> > bind of the NHI, downstream port reset (PORT_CS_19.DPR), and router
> > offline/online over the sideband (-ETIMEDOUT). The last two were done w=
ith local
> > debug attributes.
> >
> > What happens (stock driver, dynamic debug on)
> > ---------------------------------------------
> > 07:45:24.067065 acking hot plug event on 0:1
> > 07:45:24.067860 0:1: hotplug: scanning
> > 07:45:24.067977 0:1: is connected, link is up (state: 2)
> > 07:45:24.068852 0:1: reading NVM authentication status of retimers
> > 07:45:24.214869 acking hot unplug event on 0:1
> > 07:45:24.669863 0:1: disabling sideband transactions
> > 07:45:25.171160 0:1: hotplug: no switch found
> > 07:45:25.171489 0:1: xdomain unplugged
> > (no further events)
> >
> > The unplug arrives about 150 ms after the plug, while tb_retimer_scan()=
 is
> > using the sideband, and the following plug event never comes.
> >
> > With a 1000 ms delay before tb_retimer_scan()
> > ---------------------------------------------
> > 07:52:14.248412 acking hot plug event on 0:1
> > 07:52:14.249559 0:1: host scan: delay 1000 ms, skip retimer 0
> > 07:52:14.413749 acking hot unplug event on 0:1
> > 07:52:14.575484 acking hot plug event on 0:1      <- now it arrives
> > 07:52:15.298435 0:1: reading NVM authentication status of retimers
> > ...
> > 07:52:15.605604 0:1: host scan: delay 1000 ms, skip retimer 0
> > 07:52:18.177582 0-1: new host found, vendor=3D0x1d6b device=3D0x4
> >
> > Our hypothesis: the link drops and re-trains by itself about 150-330 ms=
 after
> > the cable goes in, and sideband accesses during that window prevent the=
 second
> > plug event. We have not proven this.
> >
> > Results (one unplug/replug per trial)
> > -------------------------------------
> > Port      Delay    Trials   Stayed dead   Cable out for (approx.)
> > JHL9580   none     6        6             6-45 s
> > JHL9580   300 ms   10       0             about 5 s (one cable/port onl=
y)
> > JHL9580   1000 ms  30       0             9-37 s (both ports)
> > AMD USB4  none     8        0             about 5 s (front ports)
> > JHL9580   none, stock driver, pcie_aspm.policy=3Dperformance
> >                    3        3             about 7.5-8.7 s
> > JHL9580   none, stock driver, freshly reinstalled Ubuntu on one box
> >                    1        1             about 6 s
> >
> > "none": 2 trials with the unmodified distro driver, 4 with modified bui=
lds with
> > the same scan path. One of them used a 6 s unplug, the same timing as t=
he 300 ms
> > and AMD rows, and the port stayed dead.
> >
> > The last two rows were run later, with the unmodified distro driver on =
both
> > machines. pcie_aspm.policy=3Dperformance (confirmed in
> > /sys/module/pcie_aspm/parameters/policy) did not change the result. In =
each
> > trial the unplug event came about 0.14-0.17 s after the plug event, as =
in the
> > log above. The "none" rows add up to 6 + 3 + 1 =3D 10 trials, all dead.
> >
> > Possibly unrelated: we have also seen "timeout resetting host router" o=
n these
> > JHL9580 ports, at some boots with a cable connected and after rebinding=
 the NHI.
> >
> > So we see it only on the JHL9580 side. We cannot tell whether the root =
cause is
> > the retimers, the controller firmware, the board, or the driver's timin=
g, and we
> > have not tested other JHL9580 boards.
>
> I did not check too deeply but maybe this happens because your TB domain
> enters runtime suspend in the middle and it simply does not wake up from
> that?
>
> If you just block runtime suspend via
> /sys/bus/thunderbolt/devices/HOST/power/control (set it to 'on'), does it
> wake up all the time?
