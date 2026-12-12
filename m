Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065603;
	b=tlQzV/Zc2aeZCmqUAobmoRkPzCMzwvQQfsXvnJLEX5Su+doJ4GT7pOAsqXJaKWb+aSmy
	 GG5RplqAd0RPj2AWKWAm35od0DL+anM2J3wfSD/pNwRwYw7Anp5CSCMV8s+5W/CuwWhFm
	 GzvUY9h5QTq+2Udp+GMfiRpi95tcoBHrKq5gFe3zhmgjgsBU+eCt9QvGh/Fnx8SSN7Ym0
	 BWBEH+dOfUAd+rGbZ0fnprR+fS5j08XJUemcxscTUIpMJaE2uRyJPbZZd1toR9vFQO3lH
	 jgCnLoAjf6TwrXu8MJ1f8bdQjritk7lHBU58fnv889lWIUh/QVfBOJA+CzwSsid86vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065603;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Zt7SM99Die5dDYQp3um/lrR4dhHhpUym/9pQs4F7IGQ=;
	b=gMVVJZOGhCeAfCkWS9C5eeByBesc/TuMPR+yf5sNl2rpZj/IKEvTNPRH2elvS/mlhfuC
	 DtmWRay9lEYrV//4beKpJugH3fXCEtGUtL/1bUM92uIeEjEe1zWTllJLihxNJGfgGVmBF
	 +gH0RASPXsSn2vcwZ42bYwA/LvTnnUe1HnNXQWd637W70q5Mscgi0nhohWJMaRGaSK3k+
	 6HwBXNqonCiG4EttchU2n0qSgHTj6XfSebomn298gLHOLo0GE2paGF0AUKHadBdPNfULj
	 PYY06FUYzw2pLBF0P4DebDndJxGvhruKjXEWqZ/7Da+VDs4Tbpxqf+PK5noWmPczRzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njrzsXf1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE1C3606A69A;
	Sat, 12 Dec 2026 08:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njrzsXf1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB73B1F01564;
	Sat, 12 Dec 2026 08:53:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797065603;
	bh=Zt7SM99Die5dDYQp3um/lrR4dhHhpUym/9pQs4F7IGQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=njrzsXf1hvMe+ryA4EYvN9ykVfRs0MkM5hut/0QqW0JjPCojpuaOce4rjHf0z1mVM
	 irqdGH4yieFmH6J5HTfpE8VnSRzpBJhx4zU4uGWy5MFh2L7Zv+R0DrlNw1OAX/Vv+k
	 na8HXYehjDfzviLkZlS5ANSd/vLewRkXteeWqqZSTXhfNomiSfmHb78C2zktv1Slxc
	 /5iY8Y0egQBgeOkCcQ3qI1lserjeqbvWOvGC6Y3iBmYUOMKRYAU/yk6zCleSvXk0qo
	 pmHk8BBu5pODYgee7FLRNFA8OCLo8f7shhoDwWwRT1DJqH3tdtrwyYVaWmtH6qdaZK
	 Eg2ljNleiVpGg==
Subject: Re: [PATCH net-next v11 03/12] r8152: add rtl8157_change_mtu() for
 RTL8157 and RTL8159
From: netdev-bot+sashiko@kernel.org
To: hsu.chih.kai@realtek.com
Cc: davem@davemloft.net, kuba@kernel.org, netdev@vger.kernel.org,
 nic_swsd@realtek.com, linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
 edumazet@google.com, bjorn@mork.no, pabeni@redhat.com, andrew+netdev@lunn.ch,
 mail@birger-koblitz.de
Date: Sat, 12 Dec 2026 08:53:22 +0000
Message-ID: <179706560240.3148.13053272257233802178@kernel.org>
In-Reply-To: <20261208072343.2411-4-nic_swsd@realtek.com>
References: <20261208072343.2411-4-nic_swsd@realtek.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message of "r8152: add rtl8157_change_mtu() for
  RTL8157 and RTL8159" never says what actually goes wrong for users…

--

r8152: add rtl8157_change_mtu() for RTL8157 and RTL8159

This commit adds rtl8157_change_mtu() for RTL8157 and RTL8159. Instead of
the fixed MTPS_JUMBO used by rtl8156_change_mtu(), it programs PLA_MTPS
from the configured MTU, with a 10K minimum and a 0xff cap. It also makes
rtl8156_up() call tp->rtl_ops.change_mtu(), so each chip uses its own
helper.

> RTL8157 and RTL8159 used rtl8156_change_mtu(), which programs a fixed
> MTPS_JUMBO. Per the datasheet they need an MTPS scaled from the
> configured MTU instead: max_pkt_size / 64, at least 10K and capped
> at 0xff.

[Severity: Low]
Could the commit message say what actually goes wrong on these chips with
the fixed MTPS_JUMBO value? The patch has two Fixes: tags (fd3c7d080df5 and
ad2a55b63b41), so it will likely be backported to stable. It would help to
know which MTU range is affected and what the symptom is: TX failures,
truncation, stalls, or only lower performance.

This also changes behaviour at the default MTU on RTL_VER_16 and
RTL_VER_17. Before the patch they got:

    #define MTPS_JUMBO		(12 * 1024 / 64)

That is 192 (12K). With rtl8157_change_mtu() at MTU 1500, max_pkt_size is
1522, so this line:

    ocp_data = max_t(u32, max_pkt_size, 10 * 1024) / 64;

gives 160 (10K). For jumbo MTUs, up to the max_mtu of
size_to_mtu(16 * 1024) set in rtl8152_probe_once(), the value now scales up
to the 0xff cap.

Could the changelog also mention that the default MTU now gets 10K
instead of 12K?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208072343.2411-1-nic_swsd%40realtek.com
