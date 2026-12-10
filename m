Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861853;
	b=uPscndFYAguLyDyJIMbyDH5WH8z+HATiNbswlnSM05OtP92ch4ty4uyeGECFYy/d4tor
	 V6dqWahNuNaUXpqNcSe0ipfP7M1YqrAlrZVniG+58psuYxh5sxKgkc98lg15wRf0nBl+h
	 X4qCje6uG7iRNWKgbYyDpnvtlzYoG9UZnC854EodLW9Xz7d768WLdWbPBHVkBMHbbR34u
	 p0Xv1PKfC9wkBYXm3aur+1Kn8Na38E0SqX6op7ftzzn6NNlpG828mgdLG8WCAzfYR+6+x
	 5XUPCdkt8WSFXct8+Qpi/Abbrj71YTNl7hanJRSqyPz6JqaxSVvwXVmyFDlQiVfXntw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861853;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pQeBVYwsq6nOCRJWW5q9d0G8rsKMpZd6VGCR76eDAlw=;
	b=vlQ7jB8S3bJDytk60prhTs3ic54mZkEjR2Q9YQu/Sz6+KWRVCj+m6kF2BotsfEgsQ7KS
	 6FZcG9zY7hy4wxWw8U4GNvJgAJE8q3hsK/DdKJfXyVhJGiQ9F3PHb6BgwhWWI7rvUs6M5
	 9pgt5YP1fHaCbx1pfHOlmpVBy+DgWFQVOGSueA5WL0BQyUUn9PQ8i2heLhA9J+PdpXZev
	 eKYKKv1i5FN1CdRFXpaeu3xLlyth+WRiL8jB9ztK11wAB9bA8EbDr5Fluw+POjMTqnzlD
	 d1beiHHApAg6BY/O5he9URVFAaEKWnn5fj9hfkavUmY0mhaO1LNn5enS+xpK+lNXjVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Tsf1/6zA";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A07B4606A323
	for <linux-usb@vger.kernel.org>; Thu, 10 Dec 2026 00:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A07B4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tsf1/6zA
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3866a784546so2240691eec.0
        for <linux-usb@vger.kernel.org>; Wed, 09 Dec 2026 16:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861852; x=1797466652; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pQeBVYwsq6nOCRJWW5q9d0G8rsKMpZd6VGCR76eDAlw=;
        b=Tsf1/6zAA7Wflmafax2qpUsxA5k/HIzATTcnT79ntPEW4ElKkH2ve/22ZqJsuh6Y2O
         y2mnfcTAS/qjSKegd5p1QITAIsnMSWSN7X1oxr3ZhiHjG9+oalnrEDT6uzGqqp9Mt6iY
         Ww92OBI7kFkyqv70hkdJJdwIfGIDhLKrlwTXuj31r1i7hpbagnGmTApTO5KPCtuFm7Xs
         Cmt1ja1j1te6OAnsPo/850r++qdwc/5FF8J3WAdtimK5bXKhGL5wdFtq3yIRUif16yEl
         qe4yUnwXW9ylxPNiIM8ubUPZ0WyFkvexVoqR1ilaDm+vbIEzlGnlYmjEnL5djKIFssBF
         oxow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861852; x=1797466652;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pQeBVYwsq6nOCRJWW5q9d0G8rsKMpZd6VGCR76eDAlw=;
        b=eDGF8MG4U8xekvqBOzVTQzCA94Vr+KZpMsqbpXS050M8S5z8juIfIC1Td3Ho5S7yag
         EKBnBCw36N6OSFT/nTMk+Gg+uGbHSnoEsBBJ+PqXyzmFOOwJmhhfoLBRX7mbAg9G21Q6
         eXHLpfCM0vF5iVCjFuEdRbzH2dIuYaxYgWUnFlZF9V3jiqiikWhLMISlZyWT1gBcbIbm
         pgrT4ezfNkaZNyjNQsDCCg2VETt5Nja8y1XZwxFM8tAeR9xuwG1prGBQprh2nqqMz23j
         fjar8CAjdjlfIKgigwtgan6tJD2XKOEfbFBVgy/fC1FL2L/8BGPQUWldXHzuQEzrzpRx
         UyeA==
X-Forwarded-Encrypted: i=1; AL+hErHoD52hr+6mNMIe9YwF+FIr4N4YO+gfASySJHXc8k5YmcDsJknkh3KAacZFMuGRnFzc4q6pYm+VWEc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEq7AFYHvAJN+/HsSnxQ0N4GoWAQfKRlupMjWxnTpbJX4A/D6nY
	idn7Yt9FxVGJe059DUNdBGBNh0nRiUJzCFnulpQqYaVMSZWUKEmI9e4S
X-Gm-Gg: AZFdTZciQanve6mDpp8Sl++8ny5f5eH6MqcPGIZZevw4miUhbzU8VBeyuGoY4nz88VH
	ztwdC4dALQsUYXFyt66GmdsNklxBQUNBmRp8SeTXuhhlqsGN7CyBc+zahbQoD0mJ/UtmrEAnsZY
	m30XOzKK5lP/dmvv8l8VnkH8vYwAMhtuC00EoXN5taokL7qYgsL56GE49yh/18r/s55VONdA9oJ
	XOUyi+IxdVd40i6Sf+2SBETSwLaHr7wvc4sFYLUOGJRXKUesu8JjvzUArEVR+ZhZfo2DFdd85ML
	KYNXySaXja7jiG+mBsVlr2ZKUHFNflh/iSJc1+I7ni5q7chrn7IZ7Gomes+9Uklf6kbdgmSB1gz
	YdQtquYWSc/4ibj0vxZsYxI0zfMbuR2M32IMm8U3fHGT71jFpnpsA23pLJiXV2rQ4PdBj7ZPpxQ
	l6QWb/dIHES86KktfHPj0kRFC1fwFj8hHcjI9NSPKwjC5wi3RoeM36GXyybc9WnBu8Bj5e/ZuZ1
	Alnrs6EbemoHyUw8tF9DTgEAsQkUdH4PbKRbyaOebJ+zmFNu9NkUtCilYP5uyKqchxnk4k+NV5E
	H9Q+fLMlEOz24OeThNcWfo/N+aYoeBUwcBOmRGVls7S8eYetM64iyFKAND03zivJohjGlhmSIxT
	JZ0oEXI1niqDSrg6DQrRImj1dGnaPCw==
X-Received: by 2002:a05:7301:18a6:b0:385:b8f4:755d with SMTP id 5a478bee46e88-389bc359b6cmr4015598eec.20.1796861851692;
        Wed, 09 Dec 2026 16:17:31 -0800 (PST)
Received: from lappy.taila8a9bd.ts.net (108-228-232-20.lightspeed.sndgca.sbcglobal.net. [108.228.232.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm15328572eec.29.2026.12.09.16.17.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:17:31 -0800 (PST)
From: "Derek J. Clark" <derekjohn.clark@gmail.com>
To: jikos@kernel.org,
	bentiss@kernel.org
Cc: linux-input@vger.kernel.org,
	kernel@lists.opengamingcollective.org,
	gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	pgriffais@valvesoftware.com,
	derekjohn.clark@gmail.com
Subject: [PATCH v2 0/9] MSI Claw suspend, resume and ROM commit fixes
Date: Wed,  9 Dec 2026 16:17:19 -0800
Message-ID: <cover.1796595081.git.derekjohn.clark@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The Claw's configuration driver talks to the MCU over a single control
interface with one command outstanding at a time. Suspend and resume break
that assumption in three places:
  - A resume that resets the device leaves the driver holding state the
    MCU has thrown away.
  - A reply can still be in flight when we suspend, and a store issued
    against the suspending interface waits its full timeout before it
    fails.
  - An RGB write issued while suspended is dropped after the driver has
    already stored the new value, so sysfs reports a setting the MCU never
    received.

On top of that, three other issues exist:
  - Four write paths end with SYNC_TO_ROM, which wears on the internal
    flash for changes that only need to live in the MCU's working copy.
  - The RGB family reads and writes its state with the wrong lock or no
    lock at all.
  - The RGB work item sits on the deprecated system_wq.

This series fixes the above problems in 9 patches:

Patch 1: Queue the RGB work item on system_dfl_wq
Patch 2: Add a commit attribute for MCU settings
Patch 3: Protect the RGB state with frame_lock
Patch 4: Keep RGB state in driver memory
Patch 5: Re-init on reset during resume
Patch 6: Drain in-flight MCU traffic before suspend
Patch 7: Defer RGB updates while the MCU is suspended
Patch 8: Add RESET_RESUME quirk for MSI Claw
Patch 9: Add ABI documentation for hid-msi

Greg, patch 8 is included in the series so it stays testable as a whole.
If you prefer, I can send it to you on its own through the usb tree, just
let me know.

This revision was built and run on an MSI Claw 8 AI+ and on an MSI Claw
A8, on hid for-next and 7.3.5-valve1, using test-hid-msi.sh. The USB
quirk was found by running usbcore.quirks=0db0:1902:b on the MSI Claw A8
before the entry went into the table. Every commit here compiles and the
series passes checkpatch --strict.

This series applies to hid for-next as it stands. Kenhou Iijima's guard
against delayed 0x06 ACKs [1] touches the same command paths. I asked him
to rebase it onto this series and sent a sample diff on his thread.

Ana Veto raises a uevent when the MCU changes the mode by itself [2]. That
patch is independent of this series.

LLM Disclosure: I used a local LLM agent for this series. It worked
interactively from my instructions. I used it to discover and validate the
bugs, to brainstorm options for resolving them, and to fold the review
findings against the previous version into these commits. I ran Sashiko
against the version posted on Dec 3 and its findings are addressed here. I
have not run it against this revision.

[1] https://lore.kernel.org/all/20261205062637.84074-1-kenhou@kenhou.net/
[2] https://lore.kernel.org/all/20261117132448.57489-1-green.koala2979@fastmail.com/

---
v2:
 - Rename apply to commit.
 - Keep the requested RGB state in driver memory instead of reading it
   back from the LED class.
 - Drop the brightness_set_blocking change.
 - Retry a failed resync three times and refuse mode writes while one is
   running.
 - Serialize the RGB read against writes under rom_mutex.
 - Restore rgb_enabled after a reset.
 - Close the suspend gate before the work items are cancelled.
 - Track pending RGB updates with a generation counter and refuse a
   commit while one is queued.
 - Return -EAGAIN from the commit file and the two mode attributes when
   the MCU cannot take the write.
 - Document every attribute the driver exposes and add an F: line to
   MAINTAINERS.
v1: https://lore.kernel.org/all/20261204001846.3801336-1-derekjohn.clark@gmail.com/

Derek J. Clark (9):
  HID: hid-msi: Queue the RGB work item on system_dfl_wq
  HID: hid-msi: Add a commit attribute for MCU settings
  HID: hid-msi: Protect the RGB state with frame_lock
  HID: hid-msi: Keep RGB state in driver memory
  HID: hid-msi: Re-init on reset during resume
  HID: hid-msi: Drain in-flight MCU traffic before suspend
  HID: hid-msi: Defer RGB updates while the MCU is suspended
  USB: core: quirks: Add RESET_RESUME quirk for MSI Claw
  Docs/ABI: Add ABI documentation for hid-msi

 .../ABI/testing/sysfs-driver-hid-msi          | 249 +++++++++++
 MAINTAINERS                                   |   1 +
 drivers/hid/hid-msi.c                         | 418 ++++++++++++++----
 drivers/usb/core/quirks.c                     |   6 +
 4 files changed, 576 insertions(+), 98 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-driver-hid-msi


base-commit: 47d0d5ce3cfca63a04eabcbeef7086d06240ff97
-- 
2.56.1

