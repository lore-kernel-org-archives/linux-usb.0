Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798243436;
	b=0xAycRtiTlGTFiRc2mtMIc2StvAMoV9QLUgalwlfTRi98AFGqIao6JUvSyaSzoOsys/R
	 u2reUl1kB5czo+IWL6Cf+PdgjO5oq9H6qt//3cyHK5IXUK3v5p9ua1JQOurmTuVVpbyUp
	 mnEePITKbbVvLffcxQozZgHpYbD0r0kXVl7Xd206+MJQnSYRqwcYVizQzj0FI+0jzCfgU
	 k5Li+NeZHM0Af/o1V711Q1YcHC3h0OnrMt58NcpF8ZzL0A5XjXdVtekh5eutD5rcJ1iA9
	 wQzqLlk3DhLE2fsN76VRNaDOYQBTZZYDli1ZoKOX9yqSpRUOCNbe4he96Vmu5dF1ojA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798243436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Lpz9YMOjHYgdAPlxQKKbK9mAPfPmw+IL6y0JVANB+y0=;
	b=3nppQ+OhJVvCPB7FJeYQmEEZ8syiHfuI3dWHlS8kWO8ZsUVFhlgM5pbAOzfgrTATYUXd
	 NOYYT/g4BlfxS0ax0GmhLmxMlByxRrvPeZDlxPnMd5kR16Lf9J2m722FBWH81erV/M2Fm
	 FXlmzzHMMfZkIIh2nA2tBYi/Vr5zrx4JNDqRRGaLZF4+wRt8pWfss+TSk14nGCYKfzNEx
	 PJByhTLA45VZPYkPt/7liikDUVrX3VjyeNQ1Nkrpk6oxoSrDMZF5Kp7q9E4kBsnhZ5lUt
	 TnEqBO82+/O3YGtWFA7ehroJoE3ZcRJl9naTHPtdmWB9SmRORpmFr54FRBORVufZL4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GRxeRiqr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1791D606A31A
	for <linux-usb@vger.kernel.org>; Sat, 26 Dec 2026 00:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1791D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GRxeRiqr
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1766492b3a.2
        for <linux-usb@vger.kernel.org>; Fri, 25 Dec 2026 16:03:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798243435; cv=none;
        d=google.com; s=arc-20260327;
        b=H1Zhy7HJUAFGg0ZvtqNnuRpO5NvwHPpIqEFpWFxtnDz9K4bMI0Dx2hfXfUlH4E5Wqe
         J5Ej46xIF8xSf9yqitgLiWD3a0O+yIqmPKD0X0hNrhFIanMCMxVVIO+j4jPPYEnAyXM5
         idYteR7aPUvoK5GrOIFYseBhCDLZQIsmlxSgkbfjWd87cyimUmwNRlpnZQsWyQra/sVW
         jpYtGL5c5rZrzlsK+KArcrQSWxzO09L26JjcIPKq5/uCTeTfHYjpHDQEYsmhe8nDWjEu
         ZiNhqMsrtCIhOpxYl0bP8vHUyMJKzZc4ftkoqaA92NT7JD9jBgkFAXl/4GarP/vEnHyK
         rX0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Lpz9YMOjHYgdAPlxQKKbK9mAPfPmw+IL6y0JVANB+y0=;
        fh=lTUH+rSZaTLeKntnEPGWhQ/58Bz+D9+gxQGXC3opQUc=;
        b=iufrZymnnKmENXJg6BFhuFIhDU4An/xhSWwebftrXNDSbk9QIEFA2XVhIAl0zH92wH
         Kolo2BYEC+3Z5qhCS1w+ktmu7OBSXLWXRq78YOd05wcgELmVKbmZPqtQ4Ke62InRRWk5
         xwnZHhhsc5HO0ZMmi8JQZoYj6SucYCnp8g7qHxOS1KV0zws64f/FnQ22Ozq+ESibOZRq
         ufm7+VmWfXDT3Yha6LsTUDqeKWpky9znrs2xEApNqeq0+CNMcMkib5cCGUQWQZfgTYSi
         L3lwS6rob1q+dn5uhdlzqbdAG1rz6g0zxAOuOvxjM1sm8ueywJ3L0rrHrHamRyuU7MS7
         sbng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798243435; x=1798848235; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lpz9YMOjHYgdAPlxQKKbK9mAPfPmw+IL6y0JVANB+y0=;
        b=GRxeRiqr0Vt1fZBfsv1ibtRPuAhmYxxn9EIKGWEvW0twrQe+By2W0LoqtC/6xhzd3N
         a4UVNlz1DuDXC+ZwYUMHzwIQMeLGgJ3lx4h2zSXF5Ndk0UlVZNwi6DOM6mJMNUtoiwZu
         /vqjeKRXRABBFjDWVhlWRkmT3ww//lnvrEl43V7DmBNRVcVPmjCjPjkLFEvZ6jup1X8j
         3rD+Ns7CvTJlgLfreAk5f5b7vPrZaqF2hOwMG4aaGR3OqC+7U7+egY1WGnv0jI2ECjtw
         SATUeBkWWsLAAVUaYZ5zTURIljdRJXt7uzXB3tfHxmob6Abv6crkAN5VuBnji4i+buyy
         dopA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798243435; x=1798848235;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Lpz9YMOjHYgdAPlxQKKbK9mAPfPmw+IL6y0JVANB+y0=;
        b=mqikSLptn/wF4l/31F5ncj/72wEZzxiB6PKZHsifHzn8SB7mNHsn/4JPLgSylyL3z0
         UbjQiO5FJoDjtkIO/wyytVbBLs+FAv1tGjb6u1JVH9zCGCuN1/4sVwMqfVn+Ey8HRkSC
         PWQb8KDh5vT38qM/hT3EZ4lCxqjCYjtdYHPCUa+BSLyYeEPEV/j+SVC+K018TstvYYpZ
         ATEA1hn5bd1niw7/3mLiaMFE8tX+Yc6zzV3C/Gt7611/JEMJBDgcRaCeVK/JfyMQmvel
         w4pojbWUQonJf4v7NhnA6zXsfaD2g3KyP+4AJ4IJgJXSTDB+8CxpmBlaYR+7fIXF+CCy
         sMzw==
X-Forwarded-Encrypted: i=1; AL+hErH0p+NbmBjUBbe/6009lIYe+FeJ9H0qgHdyw5XFAjpZYQ7UTLiPEGMQVlwO9ICc7DIJT0GnW8XQhO8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJLI2YuPRW+cLAElWL368a9FOv7IHJtXXmwpyPBkgL/SErC/ur
	D+/XgeIpanViDwPaIv/dh68CqIm1YWWSR5Ho4IRopH6agHtHsWuKV2/LPl6eGDtf7aXbdK8tho9
	DqRMbJwLikp+3H2jsEN3eosuAsundvYfnGJwe25k=
X-Gm-Gg: AZFdTZfXhRPRmaYRdydMkr67OBIMSnM2/H5KjYQFN+sM6P6juWjTuPA5wuAQGvafEzf
	NDcMJ9mmNhy3uh2b7+SMRYYn4xQGIC39IzCd1P/0v97wi5mta8AnrtEOQqucKMHDSwGa3xxSKB8
	AoqR24gZRIIAIHEL3Jh/5V/Q4fRxGDgvj6/6Oeq86HS8s1Qs2PK3MKUa7CUkETVAGUi90j41ttR
	OhDV1X7TI3vpcBXiqCKCZpo7DIsPaZdzcUa/UInbPVdeHjjuTwG2Q5g92SPIrnbBQV7F54s4V28
	1jcCo7NYrrpUGo/WDQEa7lcFGqYgI/u+57n1G65lVGmT2/ZlWBxAbUbNz5WylP47eBWZcwh1tuV
	9ELZhPqExi1DOtutZV+/2gYMB+VMzygWyzq/KIu1NqWuwSKj0UsvChUBlAbguSj1GoY6myl/m/4
	dfSXDJZ3itzx9LiOHL
X-Received: by 2002:a05:6a00:1c84:b0:8f1:5f8e:3dc3 with SMTP id
 d2e1a72fcca58-8f274dc8560mr9963761b3a.28.1798243435383; Fri, 25 Dec 2026
 16:03:55 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Igor Borzyszkowski <igorborzysz@gmail.com>
Date: Sat, 26 Dec 2026 01:03:44 +0100
X-Gm-Features: Aa3M54oOpa4m46ebmE2Rr1S3wIgHOrMtcW6jCaEnGrPJPC2OEmSmcyL8G6cvSVw
Message-ID: <CANcQY01CnAkafmRevkSqGVDfmTa=gaC7wjk0bgz+6n15uHuDpA@mail.gmail.com>
Subject: [BUG] xhci: AMD 1022:1639 loses host after full-speed EP0 timeout
To: mathias.nyman@intel.com
Cc: gregkh@linuxfoundation.org, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

During enumeration of a directly connected Novox NC-1, the initial
GET_DESCRIPTOR request yields no data to usbcore. The Stop Endpoint
command issued on cancellation then times out. All devices on the
affected xHCI function disappear. The other PCI function stays usable.

Is there a known Renoir/Cezanne issue with Stop Endpoint on EP0 at
address zero? Which controller state would distinguish a pending
USB transaction from a stalled command engine before teardown?

Environment

  HP Victus 16-e0xxx, Ryzen 7 5800H, firmware F.18
  AMD Renoir/Cezanne xHCI 1022:1639 rev 00, subsystem 103c:88ee
  PCI functions 0000:06:00.3 and 0000:06:00.4, xHCI 1.10
  Ubuntu x86_64 7.0.0-56-generic, also seen on 7.0.0-44-generic
  and 7.3.0-23-generic. No runtime test on vanilla mainline.
  Taint 12288 on the -56 test system (out-of-tree, unsigned module).
  NVIDIA module verification warning present.
  Previously enumerated as 3212:1a01 bcdDevice 1.00, full speed.
  The failed attempts are attributed by the physical connection.
  They do not provide a fresh VID:PID.

Observed sequence and reproduction conditions

1. On the same -56 boot the microphone enumerated twice on 3-1,
   taking about 140 ms from the full-speed message to identification.
   A Keychron receiver on 3-2 stayed connected. A later connection
   on 3-1 in that boot killed 06:00.4. No known good/bad kernel
   boundary. The owner previously reported success on Windows.
2. With the microphone on 1-2, enabling that port reproduces the
   failure on 06:00.3. Its internal camera and Bluetooth adapter
   disappear. Both receivers on 06:00.4 stay enumerated. The fault
   also occurred with the microphone enumerating first after host
   registration, before either internal device received an address.
3. Expect either successful enumeration or an error confined to the
   device. Instead, the host stops serving its other devices. Testing
   may disconnect storage or input devices on the affected function.

Selected kernel messages, relative to full-speed detection on -56

  +0.000 usb 1-2: new full-speed USB device number 4 using xhci_hcd
 +10.648 xhci_hcd 0000:06:00.3: xHCI host not responding to stop
endpoint command
 +10.648 xhci_hcd 0000:06:00.3: xHCI host controller not responding, assume dead
 +10.648 xhci_hcd 0000:06:00.3: HC died; cleaning up

Separate -56 trace with USB_PORT_QUIRK_FAST_ENUM only, times relative
to the first EP0 enqueue. This is a condensed timeline, not a raw dump.

  -73.022 ms  Enable Slot completed successfully (slot 3)
   -0.044 ms  Address Device completed successfully with BSR set
    0.000 ms  xhci_urb_enqueue, 1-2, slot 3, 0/64, flags 00110200
 +5017.436 ms  xhci_urb_dequeue, 0/64
 +5017.445 ms  Stop Ring queued for slot 3, endpoint ID 1 (USB EP0)
+10152.870 ms  xhci_urb_giveback, 0/64 during teardown

BSR did not assign a bus address. The trace printed ep0out-control
despite URB_DIR_IN. A separate usbmon run on -44 showed setup bytes
80 06 00 01 00 00 40 00, followed by cancellation with no payload.
Increasing initial_descriptor_timeout from 5 to 15 seconds shifted
host loss from roughly 10 to 20 seconds. This does not establish
whether the device responded on the wire.

At about 2 and 7 seconds on -56, MFINDEX advanced but ERDP and the
IRQ count did not. USBSTS was 0, IMAN 2, CRCR 8. A separate run
verified INTx instead of MSI-X and reproduced the failure. No matching
AMD-Vi fault was found. Runtime PM off, alternate enumeration order
and paired USB2/USB3 port disable/enable did not restore enumeration.
Port status bits do not establish whether VBUS actually dropped.

The old scheme produced setup command timeouts, -ETIME (-62) and
occasionally an Evaluate Context warning. The warning also addressed
by e214556a001a is absent in the initial failing normal-scheme trace.
On upstream a79543c10b20, xhci_handle_command_timeout() tears down
the host on a Stop Endpoint timeout. I have no evidence that simply
skipping that teardown would leave the DMA rings safe to reuse.

A local change to the URB trace direction only corrects reporting.
The initial transfer failure and subsequent command timeout remain
unexplained. This is a request for driver triage, not a regression
claim. OpenAI Codex helped analyze the traces and draft this report.
