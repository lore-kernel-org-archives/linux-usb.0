Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020352;
	b=b1fLlpztmdpOz3zLnlKIE4BuTyrGBaBC0iy2Afb8SjjzC5C6whnIMiU6Z5CBKWky0iR1
	 LLPrfKgTa7BDhA0w93SZOsbBV1GCzRXN9bmOT+pz7kg/QhAYtlzFijxwO4TktVVGasKkG
	 zJbWHRONHnvvCNYiH73xsGOiuga6H9mlsizTIMjueHq7iGBS6cYrxUTKrSHz7j2kgxu9e
	 MhqFYhYRMNlhtvrX4l0wpOVQAHr72hh0poBaRLjb/MXLcFcl0R2hHmIQQ8vDgic43M2Sd
	 P8AfJE55HAMl+E0H924UScu0/mHm+3UBKNOKG66IXC9ztexwF0mgkVdV5QlqnMSvPdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020352;
	h=Received:DKIM-Signature:Content-Type:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:Content-Language:To:Cc:References:From:
	 In-Reply-To;
	bh=SxxB+29oKn0pFPepM0gbLOd8qmeY0kxXQSH6xLHGHdc=;
	b=qTki7mZlznNAwPYENcwEKqywI89JQwoz8x/eXfqcv3a3x4J+4RTf6ns3snayvoncT+F2
	 OUrNTJL2/TyjvvhzFH8/+izAyv/yLjww06pCcBcKLuvH+dtQMt8X63Yvh5UkeceeInOmJ
	 AVbAI6niwpkp8dUrpGxaQBQ3DExI6dTrz5fhVnSph0jtrKJwhiG2tuRTJPwiA74HK0avn
	 G4II6F9CblcQ2pDW1YqqTe3z3yYId2MVQ6izA98Vv20KZB/b9Kj7kIZuiM6ODBaasAKmG
	 whTtRN9lYhKEeNzkA08axkuMUoGqmHmo3XwpxYKfraKPWZce20D2MVT0loFMKjyJePg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7EiWA5U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90347606A31D
	for <linux-usb@vger.kernel.org>; Fri, 11 Dec 2026 20:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P7EiWA5U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 014671F01564;
	Fri, 11 Dec 2026 20:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797020352;
	bh=SxxB+29oKn0pFPepM0gbLOd8qmeY0kxXQSH6xLHGHdc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=P7EiWA5U1DZJXRRyY3VK0rBgsc747Llq04DMKUB379C4JJqeYMuUiNpvaIeE5pmvu
	 oI7pigyIPYa4o1aS608GgvGZID473HUfwVUjJ2NEvF8CorFwXR00nZjXoc2qRtYDCJ
	 sA/AIxAIbg9D0aSw5LisyBv9Rx47DwN8wRT4Bul21qK4mq7gvsUawO/4dCSVb+RuXY
	 kycNIXGv9bEkyOriIc1APc+q/Gqhp3xNDCCGoNAGPasv00zyJ8s+ufZaACnHAGb6Iz
	 LbGOkAkNpNDe7S/4cssx57rtjEr7tZI7q0OESP0ipW8QNgaxYafypxrroKCppvJQQA
	 jULHg63Z91sYg==
Content-Type: multipart/mixed; boundary="------------yS4Ve8eU9ML0H74Z3q0iCeGc"
Message-ID: <e40869c6-cc42-4175-983e-79527f888f82@kernel.org>
Date: Fri, 11 Dec 2026 14:19:09 -0600
X-Mailing-List: linux-usb@vger.kernel.org
List-Id: <linux-usb.vger.kernel.org>
List-Post: <mailto:linux-usb@vger.kernel.org>
List-Help: <mailto:linux-usb+help@vger.kernel.org>
List-Subscribe: <mailto:linux-usb+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-usb+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-usb+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Content-Language: en-US
To: Augusto Caringi <acaringi@redhat.com>, linux-usb@vger.kernel.org
Cc: mathias.nyman@linux.intel.com, rishabh.jain1198@gmail.com,
 gregkh@linuxfoundation.org, philipp.plocke@delta4.net
References: <274036b0-4913-4082-a548-da9d9289ef1a@delta4.net>
 <20261211194613.1558106-1-acaringi@redhat.com>
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <20261211194613.1558106-1-acaringi@redhat.com>

This is a multi-part message in MIME format.
--------------yS4Ve8eU9ML0H74Z3q0iCeGc
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 13:46, Augusto Caringi wrote:
> Hi,
> 
> We are seeing a related but different symptom caused by the same commit
> (555040535119) on AMD B350/Zen+ hardware: a hard boot freeze immediately
> after the bootloader hands off to the kernel, rather than a warm reboot
> on poweroff.
> 
> Affected hardware:
>   - ASUS PRIME B350-PLUS (BIOS 6232, latest available), AMD Ryzen 3 3200G (Zen+/Picasso)
>   - Also reported on ASUS PRIME B450-PLUS + Ryzen 2400G
> 
> Symptoms:
>   - System freezes completely right after the bootloader; no kernel output at all
>   - USB keyboard loses power at the freeze point
>   - Alt+SysRq+B is unresponsive (consistent with the CPU being stuck in
>     SMM, which masks NMIs)
>   - Requires a hard reset to recover
> 
> Regression window: v7.3.6 (boots fine) -> v7.3.7 (freezes); confirmed
> independently by multiple reporters on Fedora 44 and Fedora 45. Mainline
> v7.4-rc5 is also affected.
> 
> Reverting 555040535119 fixes the boot freeze (confirmed via scratch build
> on Fedora 45). Note that "XHCI Hand-off" was already enabled in the BIOS
> on the affected B350-PLUS system, so that setting did not prevent the
> issue. No newer BIOS firmware is available for the B350-PLUS.
> 
> Interestingly, on the B450-PLUS a BIOS update resolved the issue,
> suggesting the SMM handler for xHCI ownership was fixed in newer firmware
> -- but that path is unavailable to B350-PLUS owners.
> 
> Since the freeze occurs in quirk_usb_handoff_xhci() during boot (not at
> shutdown), Michal's proposed xhci_shutdown() fix would not address this.
> Combined with Philipp's finding that the xhci_shutdown() patch also does
> not fix the B550 poweroff issue, we are planning to revert 555040535119
> in Fedora. Do you have a different fix in mind upstream?
> 
> Red Hat Bugzilla reference: https://bugzilla.redhat.com/show_bug.cgi?id=2596433
> 
> Regards,
> Augusto Caringi

Can you see if this helps?

If it doesn't we might just want to revert and revisit this.

--------------yS4Ve8eU9ML0H74Z3q0iCeGc
Content-Type: text/x-patch; charset=UTF-8;
 name="0001-usb-pci-quirks-mask-xHCI-SMIs-before-asserting-OS-ow.patch"
Content-Disposition: attachment;
 filename*0="0001-usb-pci-quirks-mask-xHCI-SMIs-before-asserting-OS-ow.pa";
 filename*1="tch"
Content-Transfer-Encoding: base64

RnJvbSAyODYzMjM4ZjczZTU0ZGQxZWY3MjYxNjk5NGVlNDZmMjgwM2NjMmY5IE1vbiBTZXAg
MTcgMDA6MDA6MDAgMjAwMQpGcm9tOiBNYXJpbyBMaW1vbmNpZWxsbyA8bWFyaW8ubGltb25j
aWVsbG9AYW1kLmNvbT4KRGF0ZTogRnJpLCAxMSBEZWMgMjAyNiAxNDoxMToyMiAtMDYwMApT
dWJqZWN0OiBbUEFUQ0hdIHVzYjogcGNpLXF1aXJrczogbWFzayB4SENJIFNNSXMgYmVmb3Jl
IGFzc2VydGluZyBPUyBvd25lcnNoaXAKClNpbmNlIGNvbW1pdCA1NTUwNDA1MzUxMTkgKCJ1
c2I6IHBjaS1xdWlya3M6IGFsd2F5cyBhc3NlcnQgeEhDSSBPUwpvd25lcnNoaXAiKSwgcXVp
cmtfdXNiX2hhbmRvZmZfeGhjaSgpIHNldHMgdGhlIEhDIE9TIE93bmVkIHNlbWFwaG9yZQpl
dmVuIHdoZW4gSEMgQklPUyBPd25lZCBpcyBjbGVhci4gQW4gQVNVUyBCMzUwLVBMVVMgdGhl
biBmcmVlemVzIGFmdGVyCnRoZSBib290bG9hZGVyIHdpdGggbm8ga2VybmVsIG91dHB1dCwg
YW5kIGFuIEFTVVMgQjU1MC1QTFVTIHJlc2V0cwppbnN0ZWFkIG9mIHBvd2VyaW5nIG9mZi4g
UmV2ZXJ0aW5nIHRoYXQgY29tbWl0IGZpeGVzIGJvdGguCgpXaGVuIHRoZSBCSU9TIGhhcyBz
ZXQgU01JIG9uIE9TIE93bmVyc2hpcCBFbmFibGUgaW4gVVNCTEVHQ1RMU1RTLCB0aGUKY29u
dHJvbGxlciByYWlzZXMgYW4gU01JIHdoZW5ldmVyIE9TIE93bmVkIGNoYW5nZXMgKHhIQ0kg
c3BlYyAxLjIsCnNlY3Rpb25zIDQuMjIuMSBhbmQgNy4xLjIpLiBUaGUgc3BlYydzIEJJT1Mg
c3RhdGUgbWFjaGluZSBkZWZpbmVzIGEKcmVzcG9uc2Ugb25seSB3aGlsZSBCSU9TIE93bmVk
IGlzIHNldDogdGhlIEJJT1MgY2xlYXJzIGl0LCB3aGljaCB0aGUgT1MKaGFuZHNoYWtlIHdh
aXRzIGZvci4KClRoZSBTTUlzIGFyZSBtYXNrZWQgYWZ0ZXIgdGhlIE9TIE93bmVkIHdyaXRl
LiBXaXRoIEJJT1MgT3duZWQgY2xlYXIsCnRoYXQgd3JpdGUgcmFpc2VzIGFuIFNNSSBhdCBm
aXJtd2FyZSB0aGF0IGhhcyBub3RoaW5nIHRvIGhhbmQgb3Zlci4KCkEgaGFuZGxlciB0aGF0
IG5ldmVyIHJldHVybnMgd291bGQgZml0IHRoZSBCMzUwIGZyZWV6ZSwgYW5kIG9uZSB0aGF0
CmxlYXZlcyB0aGUgY29udHJvbGxlciB1bmZpdCBmb3IgUzUgdGhlIEI1NTAgcmVzZXQuIFRo
ZSBTTUkgaXMgbm90IHlldApjb25maXJtZWQgYXMgdGhlIHRyaWdnZXIgb24gdGhhdCBoYXJk
d2FyZS4KCldoZW4gQklPUyBPd25lZCBpcyBjbGVhciwgbWFzayB0aGUgU01JcyBhbmQgY2xl
YXIgdGhlIHBlbmRpbmcgZXZlbnRzCmJlZm9yZSBzZXR0aW5nIE9TIE93bmVkLiBXaXRoIEJJ
T1MgT3duZWQgc2V0IHRoZSBvcmRlciBpcyB1bmNoYW5nZWQsIHNvCnRoZSBCSU9TIHN0aWxs
IGdldHMgaXRzIFNNSSBhbmQgcmVsZWFzZXMgdGhlIGNvbnRyb2xsZXIuIE9TIE93bmVkIGlz
CnN0aWxsIGFzc2VydGVkIGluIGJvdGggY2FzZXMuIFRoZSBtYXNraW5nIG1vdmVzIGludG8g
YSBoZWxwZXIuCgpUaGlzIGRvZXMgbm90IGNsZWFyIE9TIE93bmVkIGF0IHNodXRkb3duLgoK
Rml4ZXM6IDU1NTA0MDUzNTExOSAoInVzYjogcGNpLXF1aXJrczogYWx3YXlzIGFzc2VydCB4
SENJIE9TIG93bmVyc2hpcCIpCkNjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnCkxpbms6IGh0
dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvMzIzZjdmZTMtNmZiZi00NWVkLTg2NjUtMzEzNzUz
ZTQ1ZGQ2QGRlbHRhNC5uZXQKTGluazogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvci8yMDI2
MTIxMTE5NDYxMy4xNTU4MTA2LTEtYWNhcmluZ2lAcmVkaGF0LmNvbQpTaWduZWQtb2ZmLWJ5
OiBNYXJpbyBMaW1vbmNpZWxsbyA8bWFyaW8ubGltb25jaWVsbG9AYW1kLmNvbT4KLS0tCiBk
cml2ZXJzL3VzYi9ob3N0L3BjaS1xdWlya3MuYyB8IDMyICsrKysrKysrKysrKysrKysrKysr
KysrKystLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMjUgaW5zZXJ0aW9ucygrKSwgNyBkZWxl
dGlvbnMoLSkKCmRpZmYgLS1naXQgYS9kcml2ZXJzL3VzYi9ob3N0L3BjaS1xdWlya3MuYyBi
L2RyaXZlcnMvdXNiL2hvc3QvcGNpLXF1aXJrcy5jCmluZGV4IDZhNDBkM2FiNDNiNTkuLmZl
M2YwZjFjNTNhODUgMTAwNjQ0Ci0tLSBhL2RyaXZlcnMvdXNiL2hvc3QvcGNpLXF1aXJrcy5j
CisrKyBiL2RyaXZlcnMvdXNiL2hvc3QvcGNpLXF1aXJrcy5jCkBAIC0xMTU1LDYgKzExNTUs
MTggQEAgdm9pZCB1c2JfZGlzYWJsZV94aGNpX3BvcnRzKHN0cnVjdCBwY2lfZGV2ICp4aGNp
X3BkZXYpCiB9CiBFWFBPUlRfU1lNQk9MX0dQTCh1c2JfZGlzYWJsZV94aGNpX3BvcnRzKTsK
IAorLyogRGlzYWJsZSBhbnkgQklPUyBTTUlzIGFuZCBjbGVhciBhbGwgU01JIGV2ZW50cyAq
Lworc3RhdGljIHZvaWQgeGhjaV9sZWdhY3lfbWFza19zbWlzKHZvaWQgX19pb21lbSAqbGVn
c3VwKQoreworCXUzMiB2YWwgPSByZWFkbChsZWdzdXAgKyBYSENJX0xFR0FDWV9DT05UUk9M
X09GRlNFVCk7CisKKwkvKiBNYXNrIG9mZiAodHVybiBvZmYpIGFueSBlbmFibGVkIFNNSXMg
Ki8KKwl2YWwgJj0gWEhDSV9MRUdBQ1lfRElTQUJMRV9TTUk7CisJLyogTWFzayBhbGwgU01J
IGV2ZW50cyBiaXRzLCBSVzFDICovCisJdmFsIHw9IFhIQ0lfTEVHQUNZX1NNSV9FVkVOVFM7
CisJd3JpdGVsKHZhbCwgbGVnc3VwICsgWEhDSV9MRUdBQ1lfQ09OVFJPTF9PRkZTRVQpOwor
fQorCiAvKgogICogUENJIFF1aXJrcyBmb3IgeEhDSS4KICAqCkBAIC0xMjAzLDYgKzEyMTUs
MTggQEAgc3RhdGljIHZvaWQgcXVpcmtfdXNiX2hhbmRvZmZfeGhjaShzdHJ1Y3QgcGNpX2Rl
diAqcGRldikKIAkJdmFsID0gKHZhbCB8IFhIQ0lfSENfT1NfT1dORUQpICYgflhIQ0lfSENf
QklPU19PV05FRDsKIAkJd3JpdGVsKHZhbCwgYmFzZSArIGV4dF9jYXBfb2Zmc2V0KTsKIAl9
IGVsc2UgeworCQkvKgorCQkgKiBJZiB0aGUgQklPUyBkb2VzIG5vdCBvd24gdGhlIEhDIHRo
ZXJlIGlzIG5vYm9keSB0byBoYW5kCisJCSAqIG92ZXIgY29udHJvbCwgc28gdGhlcmUgaXMg
bm8gcmVhc29uIHRvIG5vdGlmeSBpdC4gV3JpdGluZworCQkgKiBPUyBPd25lZCB3aGlsZSAi
U01JIG9uIE9TIE93bmVyc2hpcCBFbmFibGUiIGlzIHN0aWxsIHNldAorCQkgKiByYWlzZXMg
YW4gU01JIGFueXdheSAoeEhDSSBzcGVjIDQuMjIuMSksIHdoaWNoIGZpcm13YXJlCisJCSAq
IGRvZXNuJ3QgZXhwZWN0IGluIHRoaXMgc3RhdGU6IHNvbWUgaGFuZyBpbiBTTU0sIG90aGVy
cworCQkgKiBsZWF2ZSB0aGUgY29udHJvbGxlciBpbiBhIHN0YXRlIHRoYXQgYnJlYWtzIFM1
LgorCQkgKiBNYXNrIHRoZSBTTUlzIGJlZm9yZSBhc3NlcnRpbmcgT1MgT3duZWQuCisJCSAq
LworCQlpZiAoISh2YWwgJiBYSENJX0hDX0JJT1NfT1dORUQpKQorCQkJeGhjaV9sZWdhY3lf
bWFza19zbWlzKGJhc2UgKyBleHRfY2FwX29mZnNldCk7CisKIAkJLyoKIAkJICogUGVyZm9y
bSB0aGUgc3RhbmRhcmQgaGFuZG9mZiBhbmQgbGVhdmUgT1Mgb3duZXJzaGlwIHNldCB0bwog
CQkgKiBrZWVwIHRoZSBCSU9TIGF0IGJheSBkdXJpbmcgc3Vic2VxdWVudCBzdXNwZW5kcy4K
QEAgLTEyMjcsMTMgKzEyNTEsNyBAQCBzdGF0aWMgdm9pZCBxdWlya191c2JfaGFuZG9mZl94
aGNpKHN0cnVjdCBwY2lfZGV2ICpwZGV2KQogCQl9CiAJfQogCi0JdmFsID0gcmVhZGwoYmFz
ZSArIGV4dF9jYXBfb2Zmc2V0ICsgWEhDSV9MRUdBQ1lfQ09OVFJPTF9PRkZTRVQpOwotCS8q
IE1hc2sgb2ZmICh0dXJuIG9mZikgYW55IGVuYWJsZWQgU01JcyAqLwotCXZhbCAmPSBYSENJ
X0xFR0FDWV9ESVNBQkxFX1NNSTsKLQkvKiBNYXNrIGFsbCBTTUkgZXZlbnRzIGJpdHMsIFJX
MUMgKi8KLQl2YWwgfD0gWEhDSV9MRUdBQ1lfU01JX0VWRU5UUzsKLQkvKiBEaXNhYmxlIGFu
eSBCSU9TIFNNSXMgYW5kIGNsZWFyIGFsbCBTTUkgZXZlbnRzKi8KLQl3cml0ZWwodmFsLCBi
YXNlICsgZXh0X2NhcF9vZmZzZXQgKyBYSENJX0xFR0FDWV9DT05UUk9MX09GRlNFVCk7CisJ
eGhjaV9sZWdhY3lfbWFza19zbWlzKGJhc2UgKyBleHRfY2FwX29mZnNldCk7CiAKIGhjX2lu
aXQ6CiAJaWYgKHBkZXYtPnZlbmRvciA9PSBQQ0lfVkVORE9SX0lEX0lOVEVMKQotLSAKMi40
My4wCgo=

--------------yS4Ve8eU9ML0H74Z3q0iCeGc--
