Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798491059;
	b=s/P9ZHYjWfCC6lL1AiKs9L5KWql/OI7u3boaTQ+lYhqBfZkGfMo1dBFd599Z/veSunzm
	 jVahO7a02uSECTfkMeedhtXht7J9INuQbULwZDUbMfs8fmWgCCkuXc+Ip8tVYZgqKu9jK
	 13OjSunRXTZuY1rgNuZHSjy/8lLGAazseTADt5DfFNfkObnDr7kaLAHCwyAmYPxwwCSNI
	 UdTRkUkIzw6bFiG2A1g5d9sR7bYb4TquVfq2FmfLqncqEpz4sc+DvDDIrXzJt6GzBJqac
	 d5fzwr3dHlCVbF/WSlNKvJsFh73hdjhc3TbL6V87VAj8YqH9B/L+CsmtvLTFGfNtRwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798491059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:User-Agent:Content-Transfer-Encoding;
	bh=fGrnGsCMotcVHpZrSQIR6SOF6USyfDJCXrQLfd6o3Sw=;
	b=veXosqIP4Ap+3NDWVyghRq+ndfg2V/9WFKLbM1D1QlEgwnTaFRv4o/bDmXmMG1QUNeg+
	 +bAna/NqeDobBelorc+1fxpwQ3Eb96cIgaleRU1Z8siYcEpxR/dSK7xDER42hFzxhb3Z6
	 NvoT37Gv8VOGOcUaHB6TqIGoWyEMKp1O0Yy5zuVEGpc1ahtCL3pSb7Vd2VhPHgU3FVUty
	 6OV07XGOlSzKXvFdEXJVZrf9LOQdXj+1qHmTm7O7KyZDYl5U48SICxAJstgQFKnj2pfwu
	 zcEdA4CsmbgAKn61U5z0aTIAiZypN9TrF8cps2gBQaXwItOCEY8jl/DL68V+wRsJYqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wd3z0+XJ;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A23B606A682
	for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 20:50:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A23B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wd3z0+XJ
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1bc747a59so4778989a12.3
        for <linux-usb@vger.kernel.org>; Mon, 28 Dec 2026 12:50:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798491058; x=1799095858; darn=vger.kernel.org;
        h=content-transfer-encoding:user-agent:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fGrnGsCMotcVHpZrSQIR6SOF6USyfDJCXrQLfd6o3Sw=;
        b=Wd3z0+XJunu+fsCL3DuTwLDla73e52n77NXAkQrB15AxgwLqP4wT/kvQ8VllB6xVLN
         iH3WSEA2rMtcr2NcYfqfPtPkNEq0odRwIH2lx0sok/ai3mIQIHVQzqPM20v/LjoDdtvw
         tl/mvs1UXlKd1xSxh8PkuE1bdmjaTeZzf2v0Gk0sQOhmytQuOYV4lkCVFLgfPWEr0pdg
         njmiD0ImGjaNG5/Blf9xCGIunGtaEXWzXmfuF2oA378N6or6f+J24s1bwdQ2+eTy5Ey5
         o0CQ2hdIBabd86tLROxl1DKB5ky3LqRwUvEjERT11MkKruR4XuiM35RnOqQtGSpGvQ0l
         zgJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798491058; x=1799095858;
        h=content-transfer-encoding:user-agent:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fGrnGsCMotcVHpZrSQIR6SOF6USyfDJCXrQLfd6o3Sw=;
        b=CeM4YrAjSheWIWKXavEiGe7OHrhy3NwPkiQQIa0Govxvfq8Dj/MR329VfTsvrHXNlY
         uLcbBThjwMFrkG8yjpMamL5l56My+GUxDqotkgMYun0mpmuLN8xJlDACdXD7jmnRyViC
         nkx+s+q++jk83PWxfTYBirvXsGbY0tmKfl5kQ0fZOT0zD5qPORR8VeOX1L2Ez2PI/9vi
         xQJJ6yMz5HjjP1lCYEK3Dk2vVHRjvSBukQ4qzwdigaBZ/ghnz1OPl2ShcqXJEAA3heqt
         pNt6u8pO9g24llPwWcYjWnfKpZhOgtUPEVAJ9AnCcLk1DTLrqwcSxy6a5A21HbtNMEvb
         gbhg==
X-Forwarded-Encrypted: i=1; AL+hErHymcn3Yhk+BThjWfSO5MXymEraVbnXYyp11vEbtYietiR367UPzppry6V64nUVNlmuj9gwkeo0yq4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQcmCiLx3lnoRiocLm/b8oMs9ufBWgJDwyZQx1l9lBBKjlX+MV
	3g8raWeThGQIfJfEcHd2tA+I86ID7XEj8uqGhKhRpnC3Mgn5a4n4X7NN
X-Gm-Gg: AZFdTZcJOGQUBls2iDxeTo06P0DmPssec4tqeqSB5va6vhOcaRuqqtJXoMlcQ4ErMts
	VhTtWXdajVC7VTJRstOifRokRqEMWlFKSMrPBRjkhfkYuT6JrJoXviAZy9Z8OaGd0BFBlVq1WKA
	0Rg4LscEipcdQo2obyVXLCHvyIWAbhgPSV+Buj/b50A4Ji4xqDdR/XL6t5TKFOgadJCVZSoXGHH
	GjQ2V4ltHS6poCyfRUbeb8CL9fnxafpuqE2g+FtNx+GWlShG5E0wmeebeh/V0W+osF3pqctBKZF
	9FbAJe0oE3ZFIUatX9HKG2fkuOxL/JYn0V8wS19CgnhP7LqR9aGwiRyuYnAfAtepA1q2kw82F8I
	Km6Efe42uYrzzscmde/2HLLfAcgOEpoge/xZvT/y9hhdZEQvUxQomRJuxw+x2qEsY5HcLs0QmiA
	G5o5qU5UvGOBxDZtyEgwPQxhYmDX5Rs9fm5mAvyQcxIbWa4BJ5ThF8z5mm5RAqvgTJr9boWpq0z
	mnquPZEiGqukfXaeEN4KCEuWyA6dffFfXbzZw0xDFzzmZ/+KICdcYqWMelzVlCyMP6kQDfZ5FW9
	lOp0UEkP8UGDTaEPZ2pK2qP0OntCyRZXXZ5Zjn5HoC4xfohP9FRZojX/MhyS/AcHutSky0/FHgh
	gaBzTHlXkA0zfgkVAuLvwyg1hRqAzB2X0DmIkCU0B2orRVz/hqsBvyY0HXWqWMV+nsE/5Ug8mEM
	16ZtG2GUDm/VgtWqcsCl1R6ezFPXQc68OnDY7w
X-Received: by 2002:a05:6a21:9190:b0:42f:5f63:3c6 with SMTP id adf61e73a8af0-430dd41b5e9mr20167807637.26.1798491058186;
        Mon, 28 Dec 2026 12:50:58 -0800 (PST)
Received: from POWPOW.lan.iiitm.ac.in ([2a09:bac1:3680:198::1c5:eb])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a2122adbsm487093a12.18.2026.12.28.12.50.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 12:50:57 -0800 (PST)
From: Shivam Deolankar <shivam.deolankar@gmail.com>
To: Guilherme Giacomo Simoes <trintaeoitogc@gmail.com>
Cc: nkapron@google.com,
	gregkh@linuxfoundation.org,
	tiwai@suse.de,
	joshua.crofts1@gmail.com,
	skunkolee@gmail.com,
	aichao@kylinos.cn,
	nogikh@google.com,
	x-professor@outlook.com,
	linux-usb@vger.kernel.org,
	Shivam Deolankar <shivam.deolankar@gmail.com>
Subject: Re: [PATCH] usb: gadget: f_midi2: add state flag to avoid use-after-free races
Date: Tue, 29 Dec 2026 02:20:47 +0530
Message-ID: <20261228205047.24786-1-shivam.deolankar@gmail.com>
In-Reply-To: <20261227124552.21337-1-trintaeoitogc@gmail.com>
References: <20261227124552.21337-1-trintaeoitogc@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: koshi/0.3.0
Content-Transfer-Encoding: 8bit

Hi Guilherme,

On Sun, 27 Dec 2026 09:45:52 -0300, Guilherme Giacomo Simoes wrote:
> f_midi2 has no state indicating that it is in a transition (such as
> unbind or set/change mode), which leads to multiple possible
> use-after-free bugs.

Thanks for working on this. I'm new to the kernel and to this
driver, so please correct me if I have misread something. I have only
read the code, not tested it.

Could you add the KASAN report and the reproducer to the changelog? It
would help me follow the race. Which tree is the patch based on? I
couldn't find f_midi2_usb_ep_disable() in mainline.

> +	for (;;) {
> +		enum f_midi2_state old = F_MIDI2_STATE_ACTIVE;
> +
> +		if (try_cmpxchg(&midi2->state, &old, new_state))
> +			return true;
> +
> +		cpu_relax();
> +	}

As far as I understand, set_alt() and disable() can run in atomic
context. If one of them interrupts a transmit on the same CPU, the
owner cannot run again to release the state. Could this loop then spin
forever?

I wondered if a spinlock with a flag would work, similar to
transmit_lock in f_midi.c. A rough idea, not compiled or tested:

	/* new fields in struct f_midi2 */
	spinlock_t transmit_lock;
	bool stopped;	/* protected by transmit_lock */

	static void f_midi2_set_stopped(struct f_midi2 *midi2,
					bool stopped)
	{
		guard(spinlock_irqsave)(&midi2->transmit_lock);
		midi2->stopped = stopped;
	}

	/* in process_ump_transmit() and process_midi1_transmit() */
	guard(spinlock_irqsave)(&midi2->transmit_lock);
	if (midi2->stopped)
		return;
	/* existing enabled check and loop follow */

f_midi2_alloc() would call spin_lock_init() and set stopped = true.
set_alt(), disable() and unbind() would set it to true before they
touch any request, and set_alt() would set it to false only after all
endpoints have started successfully. The lock must not be held across
usb_ep_dequeue() or usb_ep_disable(), since those can call the
completion handlers. reply_ep_in() may need the same check.

> +	f_midi2_release_busy_state(midi2, F_MIDI2_STATE_UNBIND);

Is it intended that the state goes back to ACTIVE here, after
everything has been freed?

One more question: f_midi2_free() does kfree(midi2) without waiting
for the sound card to be released. Could a trigger that is already
running still touch freed memory? If so, I don't think a state field or
the lock above would fix it. A reference count dropped from
card->private_free, like free_ref in f_midi.c, might help here.

-- 
Shivam Deolankar
