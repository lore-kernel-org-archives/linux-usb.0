Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795946658;
	b=q3WE3epwPi9zYy24UTMe8/nlHiDGyIuNhxqWhyT5iqXK5jQWZ5zN0mxim/nab+5rW3Nf
	 5Xn5Ty0UO0iCKJCL3oEU82nc7FYhWWsGfL7CgZnKAfmHIDzks3SXuy18vn2SkGePN38hb
	 4qvvOJTGhOC/Q5Tyv1FzHprbII6ArnuSBpa/xHYRCfGzem4BhybqGvbK7qDXOcIDS9qvL
	 x6db8VuK6TAHTvQ8Y8Rr9VYf6S2cKIMVYJTtkzvOw+bFl0MRxkelXA88fixEScw8Hnl7F
	 2K2Y69yX7C2HjNf6Tdh5AEpx7dpuctC+ExeiR3QOv1DpFQ64nC4F/v7PgDyHy3//EjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=l2x99E4YlKAIsId6jHEpb8GzF0HWkXBp+t5KSV/eEbY=;
	b=23AtGZPVOPvfGHgRSksHHiojMnfE+UWUi6/VxsZ65SeNe8KEs4+69zc6m8HrUHmcOanv
	 iKnahgIuF7cAG89Y1GFxdXG56QTdtZyA9K6Cea6DfnxbtH+fEFw6xw6SEpLIhQ5BjKjMV
	 OWzVqc397kTioZ7YqWqVlArIlZaUYRvuY160pG2FgmMZqx1Cip8pPMbR5IBZn4Av5kQrz
	 Wal4J6QkAYyQXhSg9Dtwm2+af5Rtv97eYbx5NXw5ISrb5qxnBVD1gWq1ll+7gYYNyhHJ5
	 ExiujhFmdSm1kDNEeoK66l6nWn84ZiSa2vnejFV3geAPLTrguv1YZFPpgSANFL4ABlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=taZzVND9;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E8F5606A323
	for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 10:04:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E8F5606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=taZzVND9
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3ae0a5c1715so91384121fa.1
        for <linux-usb@vger.kernel.org>; Sun, 29 Nov 2026 02:04:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795946656; x=1796551456; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l2x99E4YlKAIsId6jHEpb8GzF0HWkXBp+t5KSV/eEbY=;
        b=taZzVND9pMVVDHjZIePQzws0UCSogOrXrOFLM+UZpSHOn+rLGy7NVImGm7zWuEqcCS
         is7JuJd2etsvNJGpwHQDZ7W913TqQfSHeCKIt71qoKQjtx91QC57EBW5azaRCpiHZJ3P
         7xY5CKCzIlHOmldiPNVDtAuB+QnOR6aYfkVRBHrYBSUmuKtNXBYm2FZ5CPq7jVn7Y7z0
         dKzYZIjAu4kZf6QaHvqwe7BjqCo+JDZ0c8PEUQd3JhaWN7ZFV/IEdJlZv783ta/NUK1a
         0lGn1YslgtvFicHWfHrRbg7pNzO0buYpQXdx9YExiU5/GGrf6meC60eZfPg9XmkZZT4F
         ZHjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795946656; x=1796551456;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l2x99E4YlKAIsId6jHEpb8GzF0HWkXBp+t5KSV/eEbY=;
        b=TRgXcuI0fENgyS8Jw7yezTu7BzSNEYtiRWAqSIo0IrprLy+yhatT44IMKfTwob5yCU
         j8TzfaLyW0hXeSj8VlAs63AFp9HZcATmdUafg95LM8VGPLFl2mDIo2WHqVQ16XULhOKo
         jss5cgSSeUWbqZEPrQmhxhJOjDy1TV8WjfmYBzKEfRMx0GbCGZPdjhbJmAB7ljfFykak
         nNwGQxMu5ZQpU7xQLOq0YLZNmlh92NhJ37j/quF9humKKeN5okRRS4qpGPtizjm5M9Bq
         y5FoJfJpFwxjs9IxttwBfbQOnpsxavlS1mEcPp3pW33rtQ4hS2BLrKBSrS/zvLdGr3Qa
         JtQQ==
X-Gm-Message-State: APuU4Z/6wxA3Y7PFqiIABL1imGcAi6/gB1kB32RqkYUIgmeuv1y7YGeI
	rTxExXS5mvkzn4I304qi0uA4g6YVO/XNY6uPxqz9apucJfcPZLfo/lWl
X-Gm-Gg: AZFdTZdxZqrHceDzvWBV3YoHaqPMbcRfnmVixK5UT1BEmS+fION+Ya+bxMBtLbQqQ4s
	s2yd8dlL3ETmXplRpcpYIl+1ijficnRAzH5pxlkuTRRk16rDRN2R4Cy2TMe5b+mtcf9UYsc7BrL
	QA/0QQ88WEG/iTkZsxGOb+2FaQpe3uNEpbIUvnFnBVfkb3VtNDrmf7mbKZ92WnY5xao6MtRSPqB
	DskmW/UhTrNcE9T+IW7RoRy/ZCrP6X2tmwpGM1wfWSSMrsSQd87M5WB0I8rg55Ua3km0s5PYNnK
	4BQTydfI0zMNQYvS7Wb63eBotj96vpmV8UfLkAmduSdn4SoCEY6PhiTztqLmFaP37KbvO8zp5j/
	Yzv88kC01z+MHMJlQ8HaflX1xEbPgERSLvwHWojD/XYyHVfNR0gZODyDZEcMee8dnQvRbVCvS7t
	ggdGmoaNWuzh9CfPwaDA8Nn74VVqUoignmSqI1AtHE0Q/3mIJoKSJSah8kjZBAI3djvLgwS4MSb
	5a2pz/RtIiKlEbXn8ARmyRFYTExDgy2/RM0Z+dY/yUcFVwHAQ7bYKfSTODxfq3grPcA1t32ip03
	ubCQ0n2aLUTgubHA0zfGlgTYAChto1kRPu45f5+8QaJh9qZqr9/eVC5XRi8ej6BhHAYI59abncn
	X3VgXDFNuxFol0HAiKdZfFa0qJLHwW5F3yESj8g+bZ944iWQ=
X-Received: by 2002:ac2:5695:0:b0:5bf:a872:e73b with SMTP id 2adb3069b0e04-5c1b7c45af4mr8292563e87.28.1795946655562;
        Sun, 29 Nov 2026 02:04:15 -0800 (PST)
Received: from ubuntu-mnaranjo-hetzner.taild673f0.ts.net (static.121.93.109.65.clients.your-server.de. [65.109.93.121])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd0419c2sm7186887e87.52.2026.11.29.02.04.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 02:04:13 -0800 (PST)
From: Manuel Naranjo <naranjo.manuel@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-usb@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	linux-mips@vger.kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	Manuel Naranjo <naranjo.manuel@gmail.com>
Subject: [PATCH 0/2] Remove obsolete AIRcable USB serial driver
Date: Sun, 29 Nov 2026 11:03:51 +0100
Message-ID: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

As the original author of the aircable USB serial driver, I'd like to
remove it from the kernel. The AIRcable USB Bluetooth dongle hardware
was last sold over 20 years ago and is no longer available or testable.

Patch 1 removes the driver itself along with its Kconfig, Makefile, and
defconfig entries. Patch 2 removes the corresponding HID ignore-list
entry and USB IDs.

Manuel Naranjo (2):
  USB: serial: remove aircable driver
  HID: quirks: remove AIRcable ignore entry

 arch/mips/configs/mtx1_defconfig      |   1 -
 arch/powerpc/configs/ppc6xx_defconfig |   1 -
 drivers/hid/hid-ids.h                 |   3 -
 drivers/hid/hid-quirks.c              |   1 -
 drivers/usb/serial/Kconfig            |   8 --
 drivers/usb/serial/Makefile           |   1 -
 drivers/usb/serial/aircable.c         | 160 --------------------------
 7 files changed, 175 deletions(-)
 delete mode 100644 drivers/usb/serial/aircable.c

-- 
2.53.0

