Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797327104;
	b=wHOSGruY8RVY94rlFV6ISqc/jnODzwFuT0+Xrv96JpHbhqGC+HO/a7aNtPpC3dPscBEK
	 LsucgmzbPORrro5ijvPunSX8e1RmR+EDq+WhKx1JYlFwYy2o+4mpVfPsjMWKlq8vEzQfd
	 hL1xEwct2pIjAwH0QP4JfvD7DrqAivTNXQKZUhoilYmKidF3rlRdur/Q7ytoGc18kHkYf
	 gKbhflbpYkFkI/ViH/9ezw9LKrORWitfkK35QTIibvTwD1jmXzzxuzCVUUsF1kcoR6pEV
	 cQHo9GyNETeEoGk495qr2+FjX6z3wkueYXmKe5UUgt1s+S4aDo07f1HV27muAeDK3xQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=gh6Q3cH1DbMN+cgL85Wz1Bya/amYswrQEZ518UNJG8Q=;
	b=C8/k7z3Hw/okL1vCURuctYb/Bh/WhjUknJKdUj9xGBbCqWJDGvB1TthOL1KQBO4BaDk6
	 Jgpq+ec63pXTzCD5oCWcQBVqWBKtUsdRnd4rssR73a09BdEYFsCmhjR+dgjOrFrpenl78
	 GDOwHhKc9PsxE2RdSOVn/18Tn3feeQApQx3KG4YaXcy/8oItvINOte6vYIOLDwR7Gs91D
	 CZCb3H1T0WaYwO9nOvE2fjIqj8AwyDhSvOYlxKjIeAA8qQaGLAmVOBgRqbMlohg+jrHcL
	 pp2utdCSQpbmIwqrmoirn3QE9p7OVu2VBVXFtwrJ08yjhj/xeUo8qWbyzVfv0DrCwOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgHwS74c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.137
Received: from mail-ej2-f9.google.com (mail-ej2-f9.google.com [74.125.228.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2CD1606A321
	for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 09:31:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2CD1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgHwS74c
Received: by mail-ej2-f9.google.com with SMTP id a640c23a62f3a-c559627ebd6so28191866b.0
        for <linux-usb@vger.kernel.org>; Tue, 15 Dec 2026 01:31:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797327102; cv=none;
        d=google.com; s=arc-20260327;
        b=kbER7wO+lGNNV7BT6QOBP1k8JMRsNdXeixCmWUtYM7KarE3AMcyNT6R/+i5s5G9bOg
         Cs0fs4EX4hSGLpUBOiRJnwZA+0yWMdTw+6Ds9aGht7DzmjRQ1JwfdeWCsU7LWYKa5lHw
         JxVIZEV/kM/8Hk7W1wPbMDPEcoKhnhxEiPnIG5zZUZs439PV1kaxUP7nwPahEhCp//iT
         fWOhk7LhpZFG+SjLCGh7mxxnO3Z6HnLbeuqVpEkpSPlETCuVS++I0J2wwESInhFxzGX5
         r9rAIVh3YdJWW5eIgacAbp/9NGNcxoh0Cwp8vIsBELfs42MwTtJ0WACSmGhhuf9a8Z5E
         Ocmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=gh6Q3cH1DbMN+cgL85Wz1Bya/amYswrQEZ518UNJG8Q=;
        fh=PO4VdQT+IyO3P4q5xc0SyMFuNYHYjX8yzJ2J6fVznVk=;
        b=azG5k3aUtOPAs6aTKpXk34YCPcH5AghuCqkzWnjKpkZ7zl4k7+YAkgNKjKddNzcw3A
         zMJn2AY1guoz96dYZkUUBJ5ZKXutOMcDTCckYrRCZMKT+W5WCq8T668R9JtKQPNZHS5p
         fG2VkdBzCtGOdT/LxAOX0dhdF6JYoFDTwLG+AqqIr4zrUuixPMPPBf8KCR+lK7MFlj1G
         ATU2N8pdoy7++P3/4L1Iqa78Bu+72DELJo4nB6ZkHIVj1oOKG2qHTAEeQvn/l8tnHIpu
         u9Vd23y6xg+7zs1Lziv5RNdcA5Nzi6r4fjc8gaklOxhod2g9ScSctfnzi0AsIUbqi1Zt
         Mq/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797327102; x=1797931902; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gh6Q3cH1DbMN+cgL85Wz1Bya/amYswrQEZ518UNJG8Q=;
        b=BgHwS74cNYIRfKROUbk0JEqJArvdOiZjJIfGrp5wXfcmcwp8MS5xFOj6M9+XMRcvMg
         p5mmB0MSU03K87Kyr+zOAxa10txfbBBZXwSdQpmIJIRLT/0TLRDd+xgxN3SvH9XOVct9
         57xjoIDxArI0cfeSwP2g3QzgBUiZZJFUksKCjEcNDxwUyUCacXyqaE7gTnu8hmqRSQaq
         2yjeB0gGPp6dptMfGM7GwmK6DSZ8IvlqgFIKcrWAvH3ZqAFpvNO9rtAfEKMFt6SRm8+s
         YHqVmQM+rbkbeQiDndikMhIjetk7LqmWYyHeC9zq9l5z/PEr7Nm9lbxNE2k405t2qydE
         sirw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327102; x=1797931902;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gh6Q3cH1DbMN+cgL85Wz1Bya/amYswrQEZ518UNJG8Q=;
        b=LP3FvUfXSZRWn9ciVXEg6GUk+Oaqnw942lklOzgOQoCTzd55lLhcpHOSVs0KbFUjoS
         Qn3J9/zbCS6cEpHwPfv7JSU6KoE6U6V5MlmgwTf4120vTE1/jXapEvruVfJG4kvUia1a
         DDWJcasHAzTbqemTETYWGP6bYwzjDSnLW0KHI5qgrcj5JbFB3AKnqgBlz5XYRCogiDp3
         xHIe3pvOb31Q/9arQusiDZBeXA/r4Il9qf3IFFmPPIDixk3Q2sEcSOui2HiwxmavmjmW
         9gz9HAeK8GGTduuHMcyPp48d+Uwd0mzFlw5q3wjnAMG4HuwbXV/6duhE9VsSQw7A/GD9
         sLbw==
X-Forwarded-Encrypted: i=1; AL+hErHaID5/LHJSxFqgHzdLAMTT+0Ko+mdKe1HhRoqmg2hNZtiYCOyXtJ+F3fV/IprhXJmEIidndKsGoIo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+jbhyWtQ2OEAS7DoTDX1hi5HV269znYNwxFt2kcgCh+LHsLdea
	/tDaqcy7fDkjw0xUrKFkj3dQoiA2m9TZdKzkkk4Dvsh7y7ZHuMYhp+mrA5n0s0WKgmENTbZqefQ
	aCLlsYTrBPDd0NxtFhIPo9OKd6hktnbiLcY6LruQ=
X-Gm-Gg: AZFdTZfY631xFK0nRd73k4FyJ5lRLt2SI45pL1TTwUeLQ9ASBe+/TG7Xc7sz5zmf6C1
	QeAlff3onRsS67bBNXdgNSNQpSX9ycgRJ8KGhocns8bnrEkbu74UUPRq+eMazNTao+Nz1bkRd6z
	fYtHby4I6O2xySqZTnRk3Tx7NXIiWRdSo0gdUZqLKpDq87su0rnmJHFNhuDuX+msNhixv7QGNSV
	IUyu7YAfjs0648CdNfPKOEPfP3WLJ+2hoXVM0PkayhSnGY0OVGmiUDFRFxwrFRdxauW3xiiZYeD
	Ojkv8cs8/ycYdm6/km9zX8RYG2SpFnKiHqyxBYLcw/fHURqlfmdIjzzRXyAsHGALAd8eEuoD1tx
	nbEHcIvnGlHX4C/XBYnXz4ZalPgu7UsHdwmX8eoVFmBXyZxU6IY/ayG0auUTbTQTgeSck2FMIA9
	WpZqfl+G2IiUxwEXc=
X-Received: by 2002:a17:906:209a:b0:c56:29e1:538f with SMTP id
 a640c23a62f3a-c564b36b798mr80238566b.35.1797327101818; Tue, 15 Dec 2026
 01:31:41 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?5YWo6ZaL44K544Ot44OD44OI44Or?= <zenkaithrottle@gmail.com>
Date: Tue, 15 Dec 2026 18:31:27 +0900
X-Gm-Features: Aa3M54os6aJgmjwpYVw4vKujugKvc4vD7PkmLya-qwbUYDg_sGItuUgPwFhZoGA
Message-ID: <CAKj1K6E9UxygDsHDzv5vpKoSCtG2xhzj1keKWN37Na0hd+R9kw@mail.gmail.com>
Subject: thunderbolt: host-to-host link does not come back after replug on
 JHL9580; delaying the retimer scan avoids it
To: Mika Westerberg <westeri@kernel.org>
Cc: andreas.noever@gmail.com, YehezkelShB@gmail.com, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

On two identical machines connected host-to-host through their JHL9580 ports,
unplugging a cable and plugging it back in often leaves the port dead until
reboot. Waiting before tb_retimer_scan() in the XDomain path of tb_scan_port()
avoided it in all our tests.

Setup
-----
- 2 x MINISFORUM MS-S1 MAX (AMD Ryzen AI Max+ 395)
- Rear USB4 v2 ports on a discrete Intel JHL9580 [8086:5781] (rev 84),
  NVM 61.83; BIOS 1.09 and 1.12, both on defaults
- No retimer devices ever appear in sysfs for these ports (no 0-0:x.y), while
  they do for the front AMD ports. tb_retimer_scan() still runs on the rear
  ports and issues its sideband transactions.
- Ubuntu 26.04.1, kernel 7.3.0-1004-oem (Ubuntu linux-oem-7.3 7.3.0-1004.4)
- Two 80 Gb/s Thunderbolt 5 cables, rear port to rear port, 80 Gb/s links,
  thunderbolt_net
- The code in question looks the same in current master (tb_scan_port()).
  We have not tested a mainline build.

Symptom
-------
After replug, usb4_portN/link stays "none" on both ends. Plugging the cable in
again produces no further hotplug events. LANE_ADP_CS_1 adapter state reads 1
(CONNECTING), or 7 (UNPLUGGED) after another replug; ADP_CS_4 reads 0x8a000000,
the same as an empty port. Only a reboot recovered it. These did not: unbind and
bind of the NHI, downstream port reset (PORT_CS_19.DPR), and router
offline/online over the sideband (-ETIMEDOUT). The last two were done with local
debug attributes.

What happens (stock driver, dynamic debug on)
---------------------------------------------
07:45:24.067065 acking hot plug event on 0:1
07:45:24.067860 0:1: hotplug: scanning
07:45:24.067977 0:1: is connected, link is up (state: 2)
07:45:24.068852 0:1: reading NVM authentication status of retimers
07:45:24.214869 acking hot unplug event on 0:1
07:45:24.669863 0:1: disabling sideband transactions
07:45:25.171160 0:1: hotplug: no switch found
07:45:25.171489 0:1: xdomain unplugged
(no further events)

The unplug arrives about 150 ms after the plug, while tb_retimer_scan() is
using the sideband, and the following plug event never comes.

With a 1000 ms delay before tb_retimer_scan()
---------------------------------------------
07:52:14.248412 acking hot plug event on 0:1
07:52:14.249559 0:1: host scan: delay 1000 ms, skip retimer 0
07:52:14.413749 acking hot unplug event on 0:1
07:52:14.575484 acking hot plug event on 0:1      <- now it arrives
07:52:15.298435 0:1: reading NVM authentication status of retimers
...
07:52:15.605604 0:1: host scan: delay 1000 ms, skip retimer 0
07:52:18.177582 0-1: new host found, vendor=0x1d6b device=0x4

Our hypothesis: the link drops and re-trains by itself about 150-330 ms after
the cable goes in, and sideband accesses during that window prevent the second
plug event. We have not proven this.

Results (one unplug/replug per trial)
-------------------------------------
Port      Delay    Trials   Stayed dead   Cable out for (approx.)
JHL9580   none     6        6             6-45 s
JHL9580   300 ms   10       0             about 5 s (one cable/port only)
JHL9580   1000 ms  30       0             9-37 s (both ports)
AMD USB4  none     8        0             about 5 s (front ports)
JHL9580   none, stock driver, pcie_aspm.policy=performance
                   3        3             about 7.5-8.7 s
JHL9580   none, stock driver, freshly reinstalled Ubuntu on one box
                   1        1             about 6 s

"none": 2 trials with the unmodified distro driver, 4 with modified builds with
the same scan path. One of them used a 6 s unplug, the same timing as the 300 ms
and AMD rows, and the port stayed dead.

The last two rows were run later, with the unmodified distro driver on both
machines. pcie_aspm.policy=performance (confirmed in
/sys/module/pcie_aspm/parameters/policy) did not change the result. In each
trial the unplug event came about 0.14-0.17 s after the plug event, as in the
log above. The "none" rows add up to 6 + 3 + 1 = 10 trials, all dead.

Possibly unrelated: we have also seen "timeout resetting host router" on these
JHL9580 ports, at some boots with a cable connected and after rebinding the NHI.

So we see it only on the JHL9580 side. We cannot tell whether the root cause is
the retimers, the controller firmware, the board, or the driver's timing, and we
have not tested other JHL9580 boards.

Test change (not meant to be merged as is)
------------------------------------------
It sleeps with tb->lock held, which is probably not what you would want; a
deferred or debounced scan may be better. The "skip" switch in the patch has not
been tested.

--- a/drivers/thunderbolt/tb.c
+++ b/drivers/thunderbolt/tb.c
@@ -17,6 +17,16 @@
 #include "tb_regs.h"
 #include "tunnel.h"

+static unsigned int xdomain_retimer_delay_ms;
+module_param(xdomain_retimer_delay_ms, uint, 0644);
+MODULE_PARM_DESC(xdomain_retimer_delay_ms,
+ "delay before reading retimers when the other end is another host (ms)");
+
+static bool xdomain_skip_retimer;
+module_param(xdomain_skip_retimer, bool, 0644);
+MODULE_PARM_DESC(xdomain_skip_retimer,
+ "do not read retimers when the other end is another host");
+
 #define TB_TIMEOUT 100 /* ms */
 #define TB_RELEASE_BW_TIMEOUT 10000 /* ms */
 #define TB_PCIEHP_ENUMERATION_DELAY 300 /* ms */
@@ -1350,7 +1360,18 @@
  * Make the downstream retimers available even if there
  * is no router connected.
  */
- tb_retimer_scan(port, true);
+ if (PTR_ERR(sw) == -EIO || PTR_ERR(sw) == -EADDRNOTAVAIL) {
+ unsigned int delay = min(xdomain_retimer_delay_ms, 10000U);
+
+ tb_port_info(port, "host scan: delay %u ms, skip retimer %d\n",
+     delay, xdomain_skip_retimer);
+ if (delay)
+ msleep(delay);
+ if (!xdomain_skip_retimer)
+ tb_retimer_scan(port, true);
+ } else {
+ tb_retimer_scan(port, true);
+ }

  /*
  * If there is an error accessing the connected switch

Full logs, the test patch and the trial table are here:
https://github.com/zenkai-throttle/ms-s1-max-usb4-hotplug

We are happy to test patches or collect more logs.

This was investigated with an AI coding assistant (Claude Code). A person
operated the machines, did the replugging and checked the results.

Thanks
