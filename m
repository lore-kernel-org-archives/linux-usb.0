Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605552;
	b=ZTC7dAxADpL2i+Hp2Cl7mPXDEkntcImgu3UEWacBmBoSt7WBHt4404uZvHSLKV4fnUeY
	 0R/Ix4rjsN12F6DBnFsEdh7HV5rvCNClZ05FMCUovPKpw/PVnYOvNgnKCh4rRuPvM/FSd
	 uAUMzSx0sPALQ9POvB5ZItpHHN4nQdEq/MQf8NzyICYEBj7kjj+IIjzaD+UqafUdB9119
	 ZMWkH+Y4RmQNFsIW22/HCTQ9TbQvpXR/rMfIj57xZ7sZP7tO/2uU5hve0yswe83daW/MP
	 auq+s1Me6S0Jw0zX3SopS83737n6YCRjPhfzPWlIQYWooP29pdhnhtq0hvH00BPT9tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ipNDC4VIn6bGbSQsV0Khe8BxBhs3FYk4QTyTWBjsT5k=;
	b=HwWC96RTQdhlgb4t6dydQBUf0dgHPvEAVAQeRoGSTQ81f+ykRUZQny80IgwH4e2RJteV
	 aRZUsufKTRoqWW007N7VwAEgy0YUn/hoeAAQFoyvwoXYBcOMUnV5SBafEbNELrMG7MC+4
	 YXwV6ZiXu1A/nytI1xYGUNJeW6oharSA9b6z+dP+IitWx31zzheGSKqnGlhGiglMK5GEm
	 ctY2dlbDjWpKM+MddwBURMJclOb68OHIkED7V/HADSavjURzsJLmW3bvV97Pmno2ZX15y
	 YkcEPiJeIjFZXxfrG2qNa8zFmc5CkaSKGECFhw9s3+mWfyCd0S4T/n7JQhnBssQateA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JDUcwNqw;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0B6606A32D
	for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 14:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A0B6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JDUcwNqw
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a43c0b706so3064254eec.0
        for <linux-usb@vger.kernel.org>; Fri, 18 Dec 2026 06:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797605551; x=1798210351; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ipNDC4VIn6bGbSQsV0Khe8BxBhs3FYk4QTyTWBjsT5k=;
        b=JDUcwNqwxsZJcwSfaYbLsY9J2gOlOW1O4xjLkPdSd5y31UFb6yCvNKqHftVApZWpjE
         3Y6SwdFA6Hn9YOJC6IV7KCi9syipaW2kJyAuQpaPh1p1gAwJCtg3mmcv8NuEnJkX2sBF
         ifbjLS5y9dSJwRSt8Ca6FJg88AVMEhmQam6Qvc6PqwVHQQi5cxnRbrir+vQN8SZ48S+a
         OxCvbz0OYJD52Itd3YRIrVDVbZdlgd/OUAKXdUWqph9wRIJtBaxlSAzw0rFGSjk5K6JI
         OxsQNg9XkEQZEVz21ZcYClRbCIgY8eBbm3XvxPfobIX/PBhLidpUSGNSab3Ce9wEJiDe
         Lx/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605551; x=1798210351;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ipNDC4VIn6bGbSQsV0Khe8BxBhs3FYk4QTyTWBjsT5k=;
        b=2SjVpmU2YeMY9S0VV1eK6a+cVoG2fELh37W8KbW6Gs2v0tuJg2DPMEcPBqGbimoVD1
         LMqRxrVQi8O1oS8KgFraweRH3nqmd1ueCYjaOZRkDdSLCcsIQAUsmd5GiYUyX2BSCT0U
         olkTrm5161ak9i1usKse2fQiK6FUtWflgQ2F7Xsc6e+QTOvfNxWRh/WIOuSkt6SnGTNR
         y9xeHpnG2HIhJ+GK71/FySm1JfPCWewzCFqS3SHNhEBjOGnwgyUAI0hZe47kIje8maWv
         EOrnIwsJls05WPF/RvtRtuR/sGRFF8XuKhi0EMwGJjlSVE7l4nJ1QQyoMSm1ck09Ng/3
         214Q==
X-Forwarded-Encrypted: i=1; AL+hErFPPPsYo18zLacjlpMXsral0Am4noETAPdY9ZvLTEuWHOfMZdvQjbXkA34007xM/hXgvNFNP/aHV4Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJaCojMEh4l5rvm+dK4Eq4LQMzkGfKIQVUzBSQEhR9HGOy3DuT
	9TMs4LeiFOID+Kv1iujiDGnKbTpRApKXosWC5xLrINzrJzJN4675qJGc
X-Gm-Gg: AZFdTZcI2UZ3v+DQkMvNwXCmTxbn2G4XmxvpBLGzIrDPGYp1Ij6vSFqtAfY8MQmoyaK
	HVOXDGH6QZ8KgYTM9NBInch53DSPSBLxYosT7kwvlSVtnoKTjURsSquaP/aWu88hSpVqb+WMNqj
	IdksuaU1u0agvdNlVK9+8dqTaBpx01QXbOyJ20L22hb+2N6HmRWWog/WLG2s5ENVFhSiJ5uN8S5
	U20c3xjwnAOAdUSS/JxYvvTYMRr0cSN4Pdts1KYl5IYqPThnBB5JmY181dyueKetFGlIUxMkadH
	wwcEieif6Ica0CS6oaIFSBpDQmrfTF4S4gMHFZ9BCtJb2DKjPCpUj/Pf5zpgSXICO3qeWADme3B
	BGgD6WTxBpZwpWFI9r+ZIR73hwVH5BTy4rVI179kp2tQdHNCFUBNMwn9wzdV+PzCEC7xeNTggwh
	e12uaBJZl9Y7fc/3tEfmf1f8zyUdaCuv21VfJ14EEch6yN74rMtdfzTeQKIr+qR+rTa8YdcgxxV
	D9xfdw1HLQRG8fvGVihU3WhsZj9OOgMHQNcLDHPhGuqo6rfnhe39p5HN6iP2+Oj4HUB2hrDKqyS
	otFgiMhv4XjfvAVHSlT/CESBkiJ22Hg1vJ+wfyq6Ja5zt9nNHOOjDYwPxYgwG78iloui9w==
X-Received: by 2002:a05:7300:7b91:b0:386:b0f2:fb1a with SMTP id 5a478bee46e88-38a725d196bmr7240499eec.18.1797605551095;
        Fri, 18 Dec 2026 06:52:31 -0800 (PST)
Received: from ehlo.thunderbird.net ([2607:fb91:1be5:ddb:ac39:c338:6b17:4f52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5a05ec8dsm22589893eec.21.2026.12.18.06.52.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:52:30 -0800 (PST)
Date: Fri, 18 Dec 2026 06:52:28 -0800
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org, bentiss@kernel.org
CC: linux-input@vger.kernel.org, kernel@lists.opengamingcollective.org,
 linux-usb@vger.kernel.org, pgriffais@valvesoftware.com
Subject: Re: [PATCH v5 0/9] MSI Claw suspend, resume and ROM commit fixes
User-Agent: Thunderbird for Android
In-Reply-To: <cover.1797555152.git.derekjohn.clark@gmail.com>
References: <20261215181251.742256-1-derekjohn.clark@gmail.com> <cover.1797555152.git.derekjohn.clark@gmail.com>
Message-ID: <4F61919A-0851-4282-ADD5-54AE049A66C8@gmail.com>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

On December 17, 2026 9:28:41 PM PST, "Derek J=2E Clark" <derekjohn=2Eclark@=
gmail=2Ecom> wrote:
>The Claw's configuration driver talks to the MCU over a single control
>interface with one command outstanding at a time=2E Suspend and resume br=
eak
>that assumption in three places:
>  - A resume that resets the device leaves the driver holding state the
>    MCU has thrown away=2E
>  - A reply can still be in flight when we suspend, and a store issued
>    against the suspending interface waits its full timeout before it
>    fails=2E
>  - An RGB write issued while suspended is dropped after the driver has
>    already stored the new value, so sysfs reports a setting the MCU neve=
r
>    received=2E
>
>On top of that, three other issues exist:
>  - Four write paths end with SYNC_TO_ROM, which wears on the internal
>    flash for changes that only need to live in the MCU's working copy=2E
>  - The RGB family reads and writes its state with the wrong lock or no
>    lock at all=2E
>  - The RGB work item sits on the deprecated system_wq=2E
>
>This series fixes the above problems in 9 patches:
>
>Patch 1: Queue the RGB work item on system_dfl_wq
>Patch 2: Protect the RGB state with frame_lock
>Patch 3: Keep RGB state in driver memory
>Patch 4: Track queued RGB state with a dirty flag and generation
>Patch 5: Add a commit attribute for MCU settings
>Patch 6: Re-init on reset during resume
>Patch 7: Drain in-flight MCU traffic before suspend
>Patch 8: Defer RGB updates while the MCU is suspended
>Patch 9: Add sysfs entries for hid-msi
>
>This revision was built and run on an MSI Claw 8 AI+ and on an MSI Claw
>A8, on hid for-next and 7=2E3=2E5-valve1, using test-hid-msi=2Esh=2E Ever=
y commit
>here compiles and the series passes checkpatch --strict=2E
>
>This series applies to hid for-next as it stands=2E Kenhou Iijima's guard
>against delayed 0x06 ACKs [1] touches the same command paths and is at v6=
;
>it needs a small context refresh to sit on this series, which I raised on
>his thread=2E Ana Veto raises a uevent when the MCU changes the mode by
>itself [2], and stacks behind both=2E
>
>This series kept returning to the same two problems across v1 through v3:
>
>1=2E An RGB write that raced suspend, a reset, or a commit could be
>accepted and then never reach the MCU, so sysfs reported a setting the
>device never got=2E
>2=2E A ROM commit could fire while an RGB update was in flight and write
>half-updated state to flash=2E
>
>Each earlier revision fixed one surface and left the other open=2E This
>revision fixes both, but accepts some best-effort limitations:
>  - A failed RGB write is retried a bounded number of times and then give=
n
>    up on, so a stalled MCU cannot spin forever=2E
>  - Commit returns -EAGAIN while such a write is still pending=2E
>  - An RGB update in flight delays and inbound commit or suspend for abou=
t
>    200 ms to avoid committing while frames are being composed=2E
>  - Fully serializing RGB state is not possible due to the lock order
>    required by the LED core=2E
>
>LLM Disclosure: I used a local LLM agent for this series=2E It worked
>interactively from my instructions=2E I used it to discover and validate =
the
>bugs, to brainstorm options for resolving them, and to fold the review
>findings against the previous version into these commits=2E
>
>---
>v5:
> - Hold resync flag under mode_lock and frame_lock, re-checked every stor=
e=2E
> - Return -EAGAIN during resync commit so flash never sees stale profile=
=2E
> - Stop a resync from overwriting an RGB value the user queued=2E
> - Hold a pending update off an MCU that is resetting=2E
> - Reload the stored flash profile on reset, not factory defaults=2E
> - Restore the effect and enabled defaults only when no update is pending=
=2E
> - Clear the resync flag only after the LED class is published=2E
> - Serialize a failed RGB read against the reply under cmd_lock=2E
> - Bound the reset re-read at three attempts and give up with a warning=
=2E
> - Fresh retry budget on a new store and on resume, no burn on suspend=2E
> - Lock the RGB retry counter so a fresh store rules out a false give-up=
=2E
> - Clear the dirty flag on give-up so commit stops failing for good=2E
> - Re-check the pending flag after the flash copy and refuse a racy commi=
t=2E
> - Re-arm the RGB worker with queue so a commit flush is not stolen=2E
> - Ignore a brightness store while the LED class is unregistering=2E
> - Re-arm setup and send a uevent when the commit attribute lands late=2E
> - Drop an orphan label reported by the kernel test robot at W=3D1=2E
> - Correct ABI entries: unsupported on unnamed reads, -EAGAIN on resync=
=2E
>v4: https://lore=2Ekernel=2Eorg/all/20261215181251=2E742256-1-derekjohn=
=2Eclark@gmail=2Ecom/
> - The USB reset-resume quirk was merged into usb-next [3], so it is
>   dropped from this series=2E
> - An RGB write now sets a pending flag and a generation counter when the
>   value is stored, so a write that races suspend, a reset, or a commit
>   is replayed instead of lost, and a commit that races a queued update
>   is refused=2E
> - The commit attribute now lands before the suspend deferral, so the
>   pending check exists from the moment the attribute does=2E
> - A failed RGB write is retried a bounded number of times and then given
>   up on instead of spinning or being dropped=2E
> - All reads of the suspend flag are marked, and the ABI entries now
>   match the errors the driver actually returns=2E
>v3: https://lore=2Ekernel=2Eorg/all/20261211030844=2E1379480-1-derekjohn=
=2Eclark@gmail=2Ecom/
> - Disable the RGB work item when draining it in claw_remove, so an
>   in-flight LED core callback cannot re-arm the timer after the drain=2E
> - Clamp the brightness the LED core hands to the driver, and add the
>   Fixes tag the brightness change was missing=2E
> - Refuse RGB stores with -EAGAIN during a resync, clear the pending
>   profile flag when an RGB read fails, publish the re-synced profile to
>   the LED class, and keep a pending user value for rgb_enabled=2E
> - Sample the RGB generation before frames are composed, set the pending
>   flag in the same lock section as the counter, and stop replay paths
>   from forcing an extra write pass=2E
> - Emit the change uevent once a re-sync finishes instead of on every
>   retry, and do not burn a retry when suspend closes the gate=2E
> - Drain cfg_resume before the suspend gate closes so an in-flight
>   resume cannot reopen it=2E
> - Correct the ABI entries: -EINVAL instead of unsupported on reads,
>   -EAGAIN on writes only, true or false values for reset and commit,
>   the (not set) read sentinel, the full button mapping value list, and
>   the errors and cached reads of the RGB attributes=2E
>v2: https://lore=2Ekernel=2Eorg/all/cover=2E1796595081=2Egit=2Ederekjohn=
=2Eclark@gmail=2Ecom/
> - Rename apply to commit=2E
> - Keep the requested RGB state in driver memory instead of reading it
>   back from the LED class=2E
> - Drop the brightness_set_blocking change=2E
> - Retry a failed resync three times and refuse mode writes while one is
>   running=2E
> - Serialize the RGB read against writes under rom_mutex=2E
> - Restore rgb_enabled after a reset=2E
> - Close the suspend gate before the work items are cancelled=2E
> - Track pending RGB updates with a generation counter and refuse a
>   commit while one is queued=2E
> - Return -EAGAIN from the commit file and the two mode attributes when
>   the MCU cannot take the write=2E
> - Document every attribute the driver exposes and add an F: line to
>   MAINTAINERS=2E
>v1: https://lore=2Ekernel=2Eorg/all/20261204001846=2E3801336-1-derekjohn=
=2Eclark@gmail=2Ecom/
>
>[1] https://lore=2Ekernel=2Eorg/all/20261211082859=2E97967-1-kenhou@kenho=
u=2Enet/
>[2] https://lore=2Ekernel=2Eorg/all/20261214020148=2E29140-1-green=2Ekoal=
a2979@fastmail=2Ecom/
>[3] https://git=2Ekernel=2Eorg/pub/scm/linux/kernel/git/gregkh/usb=2Egit/=
commit/?h=3Dusb-next&id=3Dba41ab8822cfdd9a9ee1c4e5772a7c4ea5cfc4bd
>
>Derek J=2E Clark (9):
>  HID: hid-msi: Queue the RGB work item on system_dfl_wq
>  HID: hid-msi: Protect the RGB state with frame_lock
>  HID: hid-msi: Keep RGB state in driver memory
>  HID: hid-msi: Track queued RGB state with a dirty flag and sequence
>    counter
>  HID: hid-msi: Add a commit attribute for MCU settings
>  HID: hid-msi: Re-init on reset during resume
>  HID: hid-msi: Drain in-flight MCU traffic before suspend
>  HID: hid-msi: Defer RGB updates while the MCU is suspended
>  Docs/ABI: Add sysfs entries for hid-msi
>
> =2E=2E=2E/ABI/testing/sysfs-driver-hid-msi          | 293 ++++++++
> MAINTAINERS                                   |   1 +
> drivers/hid/hid-msi=2Ec                         | 631 ++++++++++++++----
> 3 files changed, 798 insertions(+), 127 deletions(-)
> create mode 100644 Documentation/ABI/testing/sysfs-driver-hid-msi
>

Jiri,

Sashiko pointed out some things that were incidentally dropped during a re=
base that I missed=2E I'll spin a v6=2E

- Derek
