Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.88.97.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716236;
	b=wnhmR/A1i6iOgav34FPLJenVnPMHAwj3RO64zrCHl0j32FnhCgRYhUhpmRH50nJMWPz9
	 oqWJRWaiZAg8EJEqx7Mg7oE03vFG9QjJy/+JPqDGcZGTx6AoORJ34Ed7spXy16n9WNa+F
	 wLadBQ3fBLsvleKexTpLalLdKbfhHU3MZqXknSsDfkrei4xyMOwcoOCEwy7xEkSGhAFmH
	 q/3nkFtXbAS5TuGD2XOccZ1yzA5ZicoDd6uXPWE8jNghqWNEhDiM8Z0KiZgSzxXML9fN6
	 O2x/tHCHjywME9vxptLf2vWJSl3YbvyKgLK0n+zWjAQF9fIwyChzI+tq1jjh/xxWvUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716236;
	h=DMARC-Filter:DKIM-Signature:Received:X-Spam-Checker-Version:
	 X-Spam-Level:X-Spam-Status:DKIM-Signature:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=JXIhlAmhtpS2+HIzij77TzFJ9H3uulXeuxhEuQph/Uw=;
	b=Zjq1B+EqOrpQ4z7GpV9Bsjf/llcNUQpR/arb5k2FKqSjBarXLkyoHj1GHY5i74Def4ii
	 TH7uDRG291PKvQqnwYfst1mtp8j6gn+kTGHI/ZUWg/bCL9YgltGMVdtosOk2Q2SDpw9gv
	 qRrLWcUlPfKuHKgR+7Hk9Vkqrc+EDc+rMBHxbl2bsd+d3RMXycFlb4IcqgMnCsbyS5EDO
	 jK5hHo3Alin9GT3PbF9b6DVl33O1nJxmsYwQGbJ2MQaRzDxR+iarHShfuOjQC30GGzZpU
	 dikQ6v+Pzmb9iinFvssly+2TmneDtup944t5Lr+gstFeTGe0lL1XP2ls85zjaCMajKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=birger-koblitz.de;
	spf=pass smtp.mailfrom=birger-koblitz.de;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=iLhZZ9tI;
	dkim=pass header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=iLhZZ9tI;
	arc=none smtp.remote-ip=23.88.97.239
Received: from bkemail.birger-koblitz.de (bkemail.birger-koblitz.de [23.88.97.239])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82845606A31D;
	Tue,  8 Dec 2026 07:50:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82845606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=birger-koblitz.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=iLhZZ9tI;
	dkim=pass (2048-bit key) header.d=birger-koblitz.de header.i=@birger-koblitz.de header.a=rsa-sha256 header.s=default header.b=iLhZZ9tI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796716233;
	bh=A1CWmAx+VItHudgO/eLCU0cPK032jc2+MNL8Da+um24=;
	h=From:Subject:Date:To:Cc:From;
	b=iLhZZ9tIf4/XmYy9R2t5gTPUW1B0k/5GCmpRm5tq0SYkd3rNaAwEqYda1H2/rdoar
	 E2Attb8+gXRPMCFDkOn5URK0TggWNSTZPwN7AMun148tJzmuPmB4CDLt/1GQntKdL3
	 JArKdy4QEHejLcZXJPr6fnu47TCZrZKtM6pDZU+M3FdlWITZQ7SJWoK8q8p0KwfThA
	 ncmuwENNPW9xlGOI948lWxUZ/xRlDPyLXbcPBWERfcu5C50XuxiGmwgFrUEV8PNTv6
	 wQ1vVsgDxJocaPNjKjywMvX+4KI1M14OB9LMvHc5BVOcrAclAANIRRX/ehFc4LBGTN
	 7mBHoTx0dO7ow==
Received: by bkemail.birger-koblitz.de (Postfix, from userid 109)
	id E777E4A2EB; Tue,  8 Dec 2026 07:50:33 +0000 (UTC)
X-Spam-Level: 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=birger-koblitz.de;
	s=default; t=1796716233;
	bh=A1CWmAx+VItHudgO/eLCU0cPK032jc2+MNL8Da+um24=;
	h=From:Subject:Date:To:Cc:From;
	b=iLhZZ9tIf4/XmYy9R2t5gTPUW1B0k/5GCmpRm5tq0SYkd3rNaAwEqYda1H2/rdoar
	 E2Attb8+gXRPMCFDkOn5URK0TggWNSTZPwN7AMun148tJzmuPmB4CDLt/1GQntKdL3
	 JArKdy4QEHejLcZXJPr6fnu47TCZrZKtM6pDZU+M3FdlWITZQ7SJWoK8q8p0KwfThA
	 ncmuwENNPW9xlGOI948lWxUZ/xRlDPyLXbcPBWERfcu5C50XuxiGmwgFrUEV8PNTv6
	 wQ1vVsgDxJocaPNjKjywMvX+4KI1M14OB9LMvHc5BVOcrAclAANIRRX/ehFc4LBGTN
	 7mBHoTx0dO7ow==
Received: from AMDDesktop.lan (unknown [IPv6:2a00:6020:47a3:e800:271c:c6c5:9fde:77cb])
	by bkemail.birger-koblitz.de (Postfix) with ESMTPSA id 144074A2CA;
	Tue,  8 Dec 2026 07:50:33 +0000 (UTC)
From: Birger Koblitz <mail@birger-koblitz.de>
Subject: [PATCH net-next v6 0/2] net: usb: ax88179: Support NETIF_F_RXFCS
 and NETIF_F_RXALL on AX88179A
Date: Tue, 08 Dec 2026 08:49:27 +0100
Message-Id: <20261208-fcs-v6-0-373023f21361@birger-koblitz.de>
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAIe2F2sC/3XQS27DIBCA4atErEvF8E5XvUfVBY8hQa3sCCyUN
 vLdi3ClelEvh5nvX/AgFUvGSl5OD1Kw5ZrnqQ/66UTC1U0XpDn2mXDGNQDXNIVKXQrBS2d0jED
 65a1gyvdReSMTLnTC+0Le++aa6zKXr5FvMPa/JTNKDSijLEiMyED5pF59Lhcs9GP2n3n5fo44O
 o3v7XmzvNukWdQemHJwaMWf5Qw2K7rVQSh1BuPB4JGVeys3K7sV3Bjh+2OwcGTV3m4/11S33kp
 rrNNWJv6fXdf1B1VcOGmYAQAA
X-Change-ID: 20261126-fcs-afccb4a76dd1
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-usb@vger.kernel.org, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Birger Koblitz <mail@birger-koblitz.de>
X-Mailer: b4 0.14.2

The AX88179A-Chip family supports reception of the FCS
at the host. This is configured by enabling the AX_RX_CTL_DROPCRCERR
flag in the USB-adapters RX-controls. For AX88279-based adapters,
the flag has already been always set in order to receive
complete frames, however, the FCS is not necessarily usable, as it
is only part of the transferred up-to 8-byte padding area, and for
some frame-lengths only 2 of the 4 bytes of the FCS are transferred
to the host.
    
Note, that the AX_RX_CTL_DROPCRCERR flag has no influence on dropping
of corrupt frames already by the USB adapter, even corrupt frames
are always transferred to the host.

Add Add NETIF_F_RXFCS and NETIF_F_RXALL features for
the AX88179A and take a trailing FCS into account for MTU
verification when checking packet length in rx_fixup().

Also add code rx_fixup() in order to Count dropped packets and those
with incorrect checksum.
    

Suggested-by: Benjamin Larsson <benjamin.larsson@genexis.eu>
Signed-off-by: Birger Koblitz <mail@birger-koblitz.de>
---
Changes in v6:
- Do not recalculate AX_RX_CTL_DROPCRCERR based on features in ax88179_set_multicast()
- Correctly initialize set_multicast work and rx_ctl_lock on AX88179A
- Cancel set_multicast work before stop()/suspend() stop RX
- In ax88179_deferred_multicast_write() use locking to prevent buffer tearing
- Use spin_lock_bh() instead of spin_lock() in ax88179_set_multicast
- Also count packets without AX179A_RX_PD_RX_OK as errors when they are not dropped
- Link to v5: https://lore.kernel.org/r/20261206-fcs-v5-0-b84878a684f2@birger-koblitz.de

Changes in v5:
- Put all fixes regarding AX_RX_CTL_DROPCRCERR into first patch
- Protect AX_RX_CTL writes via spinlock
- Defer multicast register updates into ax88179_deferred_multicast_write()
  work so that they can sleep
- Link to v4: https://lore.kernel.org/r/20261204-fcs-v4-0-32773b612c81@birger-koblitz.de

Changes in v4:
- Add locking for changes in rxctl
- Include read-modify-write changes to rxctl in commit message
- Add comment to explain AX_RX_CTL_DROPCRCERR behaviour
- Link to v3: https://lore.kernel.org/r/20261201-fcs-v3-0-6c355917b17e@birger-koblitz.de

Changes in v3:
- In ax88179_set_multicast() make sure the behaviour for the older
  AX88179 devices is not changed
- Improve error checking in set_features()
- Improve lower packet length check to take FCS into account
- Link to v2: https://lore.kernel.org/r/20261129-fcs-v2-0-f60d6b105a15@birger-koblitz.de

Changes in v2:
- Do not clobber rxctl in ax88179_set_multicast(): read and update it
- Use netdev_features_t for features in rx_fixup()
- Do not include FCS trailer when NETIF_F_RXFCS not set
- Count rx_errors together with crc_errors as per definition
- Link to v1: https://lore.kernel.org/r/20261127-fcs-v1-0-0c4ede015bf5@birger-koblitz.de

---
Birger Koblitz (2):
      net: usb: ax88179: Make AX_RX_CTL_DROPCRCERR setting chip dependent
      net: usb: ax88179: Support NETIF_F_RXFCS and NETIF_F_RXALL on AX88179A

 drivers/net/usb/ax88179_178a.c     |  6 ++++
 drivers/net/usb/ax88179_lib.c      | 58 ++++++++++++++++++---------------
 drivers/net/usb/ax88179_lib.h      |  6 ++--
 drivers/net/usb/ax88179a_devices.c | 67 ++++++++++++++++++++++++++++++++++----
 4 files changed, 102 insertions(+), 35 deletions(-)
---
base-commit: eb6d6c80d35449c27471b1874f13066c09a8964d
change-id: 20261126-fcs-afccb4a76dd1

Best regards,
-- 
Birger Koblitz <mail@birger-koblitz.de>

