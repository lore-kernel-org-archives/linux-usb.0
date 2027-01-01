Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798829501;
	b=3A83CKok0md/ZeMfbXOhb5/LSluHmLc0lp6svN31I+DbfbPPStR6d8vWxVpkbpyM0CjM
	 WFc3IPL4JRCXE8KHliTZEGPwYDcOhiZywyqYoC2xwpceGg6hv44RLqbrVwZKTHnz2Kz8A
	 RN44OZfIJMq1RKkgjUKvpAwdjLZGQXyV75MLC512Ct909DyYyXNy1IlEyz+VOljuRsq2x
	 2P5q0NxiB+yEmj25fCK5mgN5ZeOBCdzs5IJJR+tPA7uoMqTtyq5colbG1+AN6WR3zovLX
	 lCnSNyOo3nJwVwhP0sINuwu3pKtoir6UYb3j1jb1PWI/pG+6Tzm8OWQAj/rlPCwsI6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798829501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=U7PPL07IbjiV6oT51iQNTmHKUBTKKN/bvmyuZ3Qq0B8=;
	b=SStzcaPUTfbTB/T1FpV7GABbgvAkpyWh3bwMcgLcbT1wwpgmQ5RnuzYhch5/vmihisss
	 QypFJ4sEQUEDsBqKd2X3NKT6sojS9BriphNes33kZ+UpJvIWaslSYd5tzJlizCDGP+n6E
	 d0BwGLWLPwohGwm57f2B7Dx/U0Le/CGlFreeAjY9LdWCWjB2omY/7Xsm1OvzX6FrqX+1b
	 phRZ0GbOXk5EzGGMTtEQMXOk5FR9hrBATq05tE6fO4Nprnzgp4/3Vm1Rn4Jex3shhcwft
	 QV3lK1EKXZAWSm+9CB4D+lsGLCZK0DZyaUmSJyCxivyabS2YFaYdUrIfEcCGY74Qnyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X0WSguTC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86A77606A31F
	for <linux-usb@vger.kernel.org>; Fri,  1 Jan 2027 18:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86A77606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X0WSguTC
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-952a565e2b2so593328785a.1
        for <linux-usb@vger.kernel.org>; Fri, 01 Jan 2027 10:51:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798829500; cv=none;
        d=google.com; s=arc-20260327;
        b=IkyBzPSTBdt3ERX4o4gJBHLR0AYWPFgWtMKXDO99DrHXJmIjant1bCsiO8HiVzqg/X
         hcs+ODclQdd6eGqB4M/ubuisYV0f431K32gP7pWUIuq49HyJ0goIpsrnlghQhCsD2gGQ
         lGY/aLrT4W65UslyUhuHZt/iDqVtAKcHa/TJBYgGe+Mc1tVxwIorGTORKcs3+jjF8nUh
         1QjJafFDbtBBaPFMVLtww+8Eo+2pkeyjozmIHuzQ2rLGoFiBW0yWdjHpCwXx/PARSyjA
         hj9IcWstFHAiDpGhIVb3N8ugBTvXVLm2afwtYDAzEYsmOysGEWFj0iLeXnB8eYaJwExW
         +TDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=U7PPL07IbjiV6oT51iQNTmHKUBTKKN/bvmyuZ3Qq0B8=;
        fh=ZDFVAD2+wSJfu9Y2Hz6meKWMLLqAr+X+i28wZr7wDzo=;
        b=kjEmd6zayFv17YqUevDz6g9CtVBxmv3nXJoB/YWXK3NejzvWEPGXJLxpsJQDFl7ASd
         svhoa9MgRSO3cjkYwEUdIAKjTOZ2vU7fbEFst0Y88mM51nlfW116c+EvXdHRaufPqziu
         5tkgg9PF0RxM6zoZ9htkE1M7MusAp7iwtjXPxpc6Bv1vtkcbI9gVujuxQzFV4/CetpiV
         bSZbHxLEdTybf+vg/IN4xDdJzoLxZ5iFRgeg/kjuqu4IHNzH3COB6eaafvpLSkzqVY6a
         AiTaBsr0vv6ulKn78ul3NAfEDieK/VOzt7xqtssoH/EVxGBlwaPukJFBFwFwUejKPPfy
         u7cQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798829500; x=1799434300; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U7PPL07IbjiV6oT51iQNTmHKUBTKKN/bvmyuZ3Qq0B8=;
        b=X0WSguTC+GMOyhddSA3803LB4kK5wwQNAfExTGhtWGnHO1KXVezxyMcViaLur+M2m8
         cA+ak4/i/teA0lhuWWM2Ptld2FhntIcKaAyOTuWqeO9Hg365W2V5SDDENcyGWhWzjUjW
         Wf30EZ3DcaIWnWGx7yQchxH5bPppqza5arwuwDzUQgY+Lizsw54WBEw0vBfZTEWODutS
         aEHY0w4RkfW0gWdwk6pVxAxLwJHEIuKOih8pavhFNQc6XWj0XBhSwh3gSjwQuECogSw0
         EfaqoAj6clCDubpKIMKuseQ9vvWxrOV7sXEQAnBn8BA3YzfUvxb7IBJX4pUZEUH+X9n+
         ibLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798829500; x=1799434300;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=U7PPL07IbjiV6oT51iQNTmHKUBTKKN/bvmyuZ3Qq0B8=;
        b=AkYj/JapQwdITl12YaAt7pD81vOY/EJU3W6bxzrqUbbEEnWcVgXxEOqJd69+3F176J
         OTW9T5Lteu+nlyJ2K5a52PnG3O4YzuMs0IeoRuHHL0i0YEtMTl/mASVzQLDPl/JncrxC
         AY/lQHtFtcAuQmBTRdFnJntf+leqIN59k92UE9yArFCU/Uxsq5DBObryUfBaOjrUoLHk
         BtgJ+VjUiEFgru6tpbecJdTSiTJLn/OQ4Q2XoCTeexXVW3PYpSFCGbfS+ZqvER1aVdAB
         hRyXOZ5zX33U5fNiWrdQEtM3YvboHVwSudcLO7PI29IYUnSFGEtPoy95gy8Tf5sNJMy+
         iliA==
X-Gm-Message-State: AB4q+uErO9CaDj/RZMgU+r71vSX6+sMsGJzZDjbrJuY9YArNjQjFA5Z9
	dimfLdIl37oWvRnYT2BSBAaqnNnkVDA8fCYdDbfmGJENvdCVAP4oeRheEMfGczxc9GeLe5fhyCt
	24tDvHiSSH/9WLbAfRwtFzawmGlZscnFA96d7
X-Gm-Gg: AZFdTZfj94i9Y3YKfG0Su/XTF3nV2SpjorgLHBDaRoGJf/Buz5VNgH7XaJcs2fs3dN0
	mDx9eY36t6ryZlogAGrGYMp+7+vmLKc+BKSOpvrKL0pVWy9f8Wvh64mjbIfZLSqaRtmac331tHl
	eM8EHud38284Yh0woIOb8kbBKDgkRJwLUwiVsUEr0tfklWA2GhjTY7VHPUr1cvmrFJbWf8TXFVJ
	1X1Rh3wruxkSIg83aJeWNjw693P8eqZ9cp2vKec/+9sawHvMQT4zC0LZkHlUtO0tVJ/A9BppSMa
	Dhpla9DrtUKhKxue+MyvGG2/QNQTf4ZA0YdN4looP5hVhOugBtrS2gM79eMdCF0jgDDa3lZMI4y
	MVfwMuPi6dBtqB9zugO+lo7gAy7POvYIN1bnQqATy4tPpFLMpfPpWyhb0bhhIm+aiTTMKqqWifR
	qgNc7mNUW6Xm5A3j6n6rX1lp5/46tNHNO7rGZkeGcND9yEm8yXOtvvQzYD/UgoLEbCLhmwj7as/
	nHOA623238IkrHRRpBHoRqzFw2BUjcOXZizIhd6uxH0ooFwsvafcQE0
X-Received: by 2002:a05:620a:440c:b0:94c:96be:5ae7 with SMTP id
 af79cd13be357-9562d278eaemr5830117685a.15.1798829500400; Fri, 01 Jan 2027
 10:51:40 -0800 (PST)
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Damian <lempickid@gmail.com>
Date: Fri, 1 Jan 2027 19:51:29 +0100
X-Gm-Features: Aa3M54plqgoXc2ube6wZ-pmT_e96C7cEJbNLbEoVyjQCfQ_tq80wCxboFfYrL7E
Message-ID: <CAE=1M64cx4h7KTJZgfFfeRdvCntPd6B49Q5LRUXVzuPzpv5rAQ@mail.gmail.com>
Subject: [BUG] thunderbolt: XDomain UAF and active timer in freed slab on UUID mismatch
To: andreas.noever@gmail.com, westeri@kernel.org, YehezkelShB@gmail.com
Cc: linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Thunderbolt maintainers,

I am reporting a use-after-free and active-timer-in-freed-slab bug in
drivers/thunderbolt found during AI-assisted code review and verified
against live mainline source. Per Documentation/process/security-bugs.rst,
this is reported publicly with no embargo.

Affected commit:
  torvalds/linux master 4282ca8931bb8199f569bb2bb46752b22b6b31f4

Affected locations:
  drivers/thunderbolt/xdomain.c:805-839, 1356-1397, 1719-1752, 2039,
                                2070-2075, 2190, 2255-2297, 2625-2651
  drivers/thunderbolt/domain.c:904-915
  drivers/thunderbolt/tb.c:2600, 3314-3329

Summary:
  When an already-enumerated XDomain receives a different remote UUID in
  tb_xdomain_get_uuid(), it sets xd->is_unplugged = true and re-arms
  xd->state_work for 1000 ms without calling tb_xdomain_remove() or
  clearing port->xdomain. The next tb_domain_unregister_unplugged_xdomains()
  call frees xd via tb_xdomain_unregister() while state_work.timer is
  still queued and port->xdomain still points to the freed struct.

Triggering conditions:
  Physical access to a Thunderbolt/USB4 link (peer host swap across
  suspend/resume, or a peer that sends PROPERTIES_CHANGED_REQUEST,
  causes property-read failure into XDOMAIN_STATE_ERROR, then sends
  UUID_REQUEST to restart handshake and replies with a different UUID),
  followed by any hotplug event calling tb_handle_hotplug() (tb.c:2600)
  or system resume calling tb_complete() (tb.c:3319). Note that under
  Documentation/process/threat-model.rst this requires a physical peer
  or cable swap.

Details:
  1. tb_scan_xdomain() allocates struct tb_xdomain with kref = 1
     (.release = tb_xdomain_release() -> kfree(xd) at xdomain.c:2039),
     sets xd->needs_uuid = true (xdomain.c:2190, never cleared), and
     stores a borrowed port->xdomain = xd pointer without taking an
     extra reference.
  2. An enumerated xd can re-enter tb_xdomain_get_uuid() (xdomain.c:1356)
     either via PROPERTIES_CHANGED_REQUEST -> XDOMAIN_STATE_ERROR ->
     UUID_REQUEST -> start_handshake(xd) (xdomain.c:805-839) or via
     tb_xdomain_resume() (xdomain.c:2070-2074).
  3. On UUID mismatch, tb_xdomain_get_uuid() (xdomain.c:1393-1397) sets
     xd->is_unplugged = true (outside tb->lock and xd->lock) and returns
     -ENODEV. tb_xdomain_state_work() (xdomain.c:1748-1752) handles
     -ENODEV via tb_xdomain_failed(xd) (xdomain.c:1719), which arms
     &xd->state_work for 1000 ms without calling tb_xdomain_remove(xd),
     clearing port->xdomain, removing debugfs, or setting xd->removing.
  4. unregister_unplugged_xdomain() (domain.c:904-915) checks only
     (xd && xd->tb == ctx->tb && xd->is_unplugged) with no xd->removing
     check and calls tb_xdomain_unregister(xd) (xdomain.c:2288) ->
     device_unregister(&xd->dev) -> kfree(xd).
  5. Consequences:
     - Active timer in freed slab: kfree(xd) runs while state_work.timer
       is still on the timer wheel (1000 ms window).
     - Immediate UAF in tb_complete() (tb.c:3319-3329): when
       tb_domain_unregister_unplugged_xdomains() returns 1, tb_complete()
       immediately runs tb_scan_switch() -> tb_scan_port() ->
       tb_scan_xdomain() -> switch_find_xdomain() (xdomain.c:2625) on
       the freed port->xdomain.
     - Subsequent XDomain requests, unplug teardown, or debugfs accesses
       likewise dereference freed xd (UAF / double-free).

Reproducer and patch status:
  Identified by static code analysis; not yet reproduced on hardware and
  no compiled/tested patch or Fixes: tag is attached yet. A step-by-step
  trigger outline can be shared privately with the maintainers on request.

Suggested fix direction:
  1. In unregister_unplugged_xdomain() (domain.c:910), require
     xd->removing (synchronized with xd->lock / tb->lock) before calling
     tb_xdomain_unregister().
  2. On UUID mismatch in tb_xdomain_get_uuid() / tb_xdomain_state_work(),
     do not call tb_xdomain_failed(xd). Instead, queue a dedicated work
     item on tb->wq (an ordered workqueue at domain.c:401, preventing
     overlap with the same bus walk in tb_handle_hotplug()) holding its
     own tb_xdomain_get(xd) reference (outside state_work, because
     stop_handshake() cancels state_work synchronously) that:
       a) acquires tb->lock, calls tb_xdomain_remove(xd), clears
          port->xdomain = NULL, tears down DMA paths, and unconfigures
          the port;
       b) drops tb->lock and calls
          tb_domain_unregister_unplugged_xdomains(tb)
          rather than tb_xdomain_unregister(xd) directly (required by
          lockdep_assert_not_held(&xd->tb->lock) at xdomain.c:2290 and to
          avoid a device_add() name collision on rescan, while safely
          skipping an unregistered XDomain that failed property read in
          XDOMAIN_STATE_ERROR before device_add() -- the bus walk visits
          only registered devices and, with fix 1, unregisters xd because
          step (a) set removing and the mismatch set is_unplugged);
       c) only then triggers topology rescan and calls tb_xdomain_put(xd).

Best regards,
Damian (kaczordodgers)
