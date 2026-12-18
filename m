Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618267;
	b=BL/Wkl6Yx7aujcYVE1CLKNQ6YdUDoUXtNakk8zmwoWrgRNB35YiqQVtWL+YW68ZMzcNT
	 GraUPNJFYLS81jgrRAdRUVTFJsIMjtd6LGku2/wBgSpZyRrZbNnx392RLF+DwGWFuaLHN
	 TZo2JDmF0QBjTxFqqVjTRNlj+chEu0dSWDpsGwpCWg8BFrksG6VPRgyB0Xqveso9MvcRn
	 Cl38iEOdVNr741SRjMo/2gMCIlemLu6sSWO/Yaox03/4+LL+9QeLW6LeIF1QAmkhQrLAf
	 jsNkece/k88amfowypdbTJfSHTFB9KZYDNCUz1uu3oNcg6tj8D2hqpcbX9ICxaDL49Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=e6NLxj5vgW0CwiPQf+9XPm84pJhty4WlYBIn0VMPAaY=;
	b=ZiyTrg+lIHTL4r3ywVDA1MM7aAiJOymoEYqUBZpKyeJjW7O5nmAwZzYqk9xI1b61FwKc
	 MDwLNDAYYXKUH1vpU/tp/nw9wSkkgomx8wlQeYe+7oWua0ucfr40xglojDaAarH05DnAs
	 GtbqmR1PHpm9cXVIn9C4bNVsvgolFoIz5b0mAmbP6PYPa553MD9cwK/2LcXrLTa2fDWjz
	 2+mm7s1X8bI3MqBeAMYswK0bW27hhXkTBf8XKjGVA+ai57uRgz0wa5XWIIDIbhlzCdiV0
	 NcMsr1OBpyxuZHAUcdnorWjf5B0IDxg5cF743SCFC3NXW1Zs0RRem8sqC9CO0H60CeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yuzi.co;
	spf=pass smtp.mailfrom=yuzifovich.name;
	dkim=pass header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=e2u8uxxx;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4419B606A32E
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 18:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4419B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yuzi.co
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yuzifovich.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yuzi.co header.i=@yuzi.co header.a=rsa-sha256 header.s=google header.b=e2u8uxxx
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so17981505e9.0
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 10:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=yuzi.co; s=google; t=1797618265; x=1798223065; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e6NLxj5vgW0CwiPQf+9XPm84pJhty4WlYBIn0VMPAaY=;
        b=e2u8uxxx+rtLmyJHNw6EGe1P05YMxJeQf3YpjOMpj/2PIWGHvwAu+73JIG5eGVxvt1
         dv625p6KUBjgUpaqfJLbtsybiMfH70fL40c/bRiu4z2LeQbbqQgkdNVFok7lclQGmUN4
         w3kTYHZVyXC4Ywd0m49lJX7mjYiMshIJ1X9iI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618265; x=1798223065;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e6NLxj5vgW0CwiPQf+9XPm84pJhty4WlYBIn0VMPAaY=;
        b=a2WbLZ4uylBJbX0hopbDki5rgwFrsPGIkPHT+zYLwnae7AHvH7NqPnmghiXRAg04CD
         mDfrhEhLWJAQYxO3A5rgZsIz4kKvXekjVMIBi/D1kR2R5TV0yducD5okHA1qGKf6zARk
         wykgn6FWwrt8ZemimEViOBOz3pt0Q0tCBHFLeHzldbamRPl74YtpiYQGWBvWLGkFZl1Y
         8TWjZPaoMm8CNkCs4VCdmaiksSN2VWfZlDeoeTZ1fh464gYy3ERKnMD8dfotjzXu5RLC
         nb++4VcgbpjwF9wxppDRLjqCfHBTnkvYM/jxaRF7ALHwHFCQVsmGtN1ex8mCMT/JBZPI
         T1wQ==
X-Gm-Message-State: AB4q+uFm2GzTv4lag+4/W3/6+iIEIqjm6LqZMnajDhb5ac8S01LgELyZ
	1t29h2pf+XkbD+lIZm0iLW0E+1zPNUQ7elTssORsMWCBZbXTLjSpZoOlt3eEzXNx968=
X-Gm-Gg: AZFdTZfgiWtT1FrNEg0UDHIaLCt0lTyo9fFt8IGOEiGOQ42A9LaBrgrF+iXIpbvploK
	bWs/aFvdAiA2ZXWLwBNRm/dDCSnHqP8xItl3B1dnu/rGs7OGAn/VYs9Ykb76LIJ5gx4nFTwv4Bg
	j3sV2VrF16Dlch7XMS0rG9YKbW6gQi9BHpOREeul1mpstCb+uWHQ5NKLZZ5XR6htuWlUFxOy9Tg
	kfm6Mqb5C4jzGSiKJyAHWTf18aIiEMbte6xcVfOp1Df1wP/FE/JJi8c7+7bh4u7bcDvyI7pgsfc
	gwFBnTllxKap23tokudFGZTQX1Yln1tLy+QFOL45er/1lXYqeSAu8ASqyq/priz1Is+PVFEk/Fy
	ZTSlkLIS0srbvibUUXbGmam8QckFkYu6g2Ioc/OG+YVszPIY1Qt/mCWd7AeYwGX2I6cXrXCx2aI
	o25k4jryXL5glHxo2cqF8GWxKMGEyDoL2Plt1mNDyQOW4TzQa3y0rkDvj6XJo5RWnKDzFOWv1AQ
	3sOP9jQ4yV4YJX+IapT8e3GdABtEl/lf+wZacf/Ri0pFIzjvBVB2A0nNJxPRCku/6QjyjMpuk3d
	Y+ynQ5q89A9OC5HOjv9bc/AOm7IaBvjjMBNRlBS4arpR4k8RpXDJF/qVauce+1sSzqe9Ja36Qd6
	RvviWQ80LRJD9GpT1hU4erBKyRLthxW3o3CcL1Jup3LD3r7qzaHEi+JZ2yZgM9DmWfpfau92JDX
	yeaNF2BLlgl/vEgLKU4YtBA+1JnPO2C5qOYcspEYi81Pg=
X-Received: by 2002:a05:600c:3f0b:b0:4bc:23a9:d35e with SMTP id 5b1f17b1804b1-4bd9e0efa5amr95607805e9.10.1797618265061;
        Fri, 18 Dec 2026 10:24:25 -0800 (PST)
Received: from terra ([78.83.170.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2c30f5sm11211275e9.11.2026.12.18.10.24.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:24:24 -0800 (PST)
From: Vadim Yuzifovich <vadim@yuzi.co>
To: Thinh.Nguyen@synopsys.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	chenyou910331@gmail.com,
	inochiama@gmail.com,
	sophgo@lists.linux.dev
Subject: [PATCH v5 0/5] usb: dwc2: gadget: descriptor DMA fixes for BNA
Date: Fri, 18 Dec 2026 20:24:16 +0200
Message-ID: <20261218182422.49650-1-vadim@yuzi.co>
X-Mailer: git-send-email 2.56.1.windows.1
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

On a Sophgo SG2002 (DWC_otg 4.20a) running as a composite gadget with
descriptor DMA, a BNA on an isochronous OUT endpoint (UAC1) never
recovers. The core holds the packet that met the BNA and raises BNA
again and again. The Rx FIFO that all OUT endpoints share stays
blocked, so EP0 and bulk OUT stall until the host resets the port.

Patches 1-3 are small fixes that patch 4 relies on. Patch 4 restarts the
endpoint after a BNA. It drops the packets the core holds and builds the
chain again. Patch 5 does the same drain when the endpoint is disabled.

Mainline turns gadget DMA off on these SoCs, so to try the series there:

  --- a/drivers/usb/dwc2/params.c
  +++ b/drivers/usb/dwc2/params.c
  @@ static void dwc2_set_cv1800_params(struct dwc2_hsotg *hsotg)
   	p->host_dma = false;
  -	p->g_dma = false;
  -	p->g_dma_desc = false;

I tested exactly that on the SG2002: drivers/usb/dwc2 from usb-next at
9357829ac604 with this series, the change above and test hooks that hold
interrupts off or hold back the function's requests, in a 7.4-rc5
kernel. UAC1 playback ran from the host throughout. The series applies
unchanged to today's usb-next; the dwc2 commits since then do not touch
the isochronous OUT paths.

- 100 rounds of holding back every request (empty queue), 200 interrupt
  holds of 3 to 40 ms and 5 holds of 3 s. The stream came back at about
  1009 completions/s after each. The host sent TEST UNIT READY and
  GET_STATUS on EP0 throughout: 79787 and 47739, none failed, slowest
  57 ms and 40 ms. 179 of the restarts came from the OUT token handler,
  after a BNA seen with the endpoint still enabled.
- 30 stream closes, 3 USB resets and 5 gadget unbinds while the endpoint
  was stopped, and 15 unbinds with the restart's drain skipped, so that
  ep_disable found the packet held and drained it. The gadget came back
  each time.
- 50 interrupt holds with the drain limited to 1 us: the drain hit the
  limit 79 times, and the stream came back each time.
In all, 1206 BNAs, 1061 restarts and 1113 drains. No drain took more
than one packet or 46 us, and the core always wrote the packet it took.

Chen-Yu tested v2 on a Milk-V Duo 256M and plans to run this version
there in late January.

Known limits:
- Only tested on one core. A completion that disables its own endpoint
  during the restart's giveback is not handled.
- The drain cannot see a packet the core has fetched descriptor 0 for
  but not yet written back. If that happens just as the drain ends, the
  write-back can land on the rebuilt chain, or at ep_disable the packet
  stays held. I never saw it on the board.
- A BNA seen while the endpoint still reads enabled is left to the next
  BNA or OUT token interrupt.
- Patch 4 no longer flushes the Rx FIFO at a BNA. It relies on the core
  writing a held packet to descriptor 0 while the endpoint is disabled,
  as the SG2002 does. I have no other core to check this on.

Changes in v5, after Thinh's review and Sashiko's review of v4 [1]:
- Patch 1 of v4 split into patches 1-5; changelogs trimmed.
- Patch 2 of v4 (bulk and interrupt IN restart) left out. It works
  around descriptors the core reads before the CPU's stores land, and
  that needs its own look.
- Isochronous OUT: the packets held at a BNA are dropped, not delivered
  to the first request. That removes the held-packet wait, the second
  chain build, the stopped/masked state, the drain retry and
  disable_count, where most of Sashiko's findings were.
- The drain uses a ktime deadline and read_poll_timeout_atomic(), and
  wmb() orders the DOEPDMA write before descriptor 0 is made ready.
- ep_disable drains an active endpoint that is not enabled, not on a
  software flag.
- OUT token handler: check EPENA before restarting.

[1] v4: https://lore.kernel.org/r/20261205130225.341741-1-vadim@yuzi.co

An AI coding assistant (Claude) was used for debugging and for drafting
the code and the changelogs. The tests ran on real hardware, and I have
reviewed the patches.

Vadim Yuzifovich (5):
  usb: dwc2: gadget: write isochronous descriptor status in one store
  usb: dwc2: gadget: skip per-frame completion on EPDISBLD for DDMA isoc
    OUT
  usb: dwc2: gadget: mark completed isoc OUT descriptors host busy
  usb: dwc2: gadget: restart descriptor DMA isoc OUT endpoints after BNA
  usb: dwc2: gadget: drain a disabled isoc OUT endpoint on ep_disable

 drivers/usb/dwc2/core.h   |   6 +
 drivers/usb/dwc2/gadget.c | 235 ++++++++++++++++++++++++++++++++++----
 2 files changed, 218 insertions(+), 23 deletions(-)


base-commit: e6fe05cfad675ef3c025519e6e5981f7273c6afe
-- 
2.56.1.windows.1

